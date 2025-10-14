<script>
  import AdminLayout from '../../../components/AdminLayout.svelte'
  import { Card, CardContent, CardHeader, CardTitle } from '$lib/components/ui/card'
  import { Button } from '$lib/components/ui/button'
  import { Badge } from '$lib/components/ui/badge'
  import { Label } from '$lib/components/ui/label'
  import { Select, SelectContent, SelectItem, SelectTrigger, SelectValue } from '$lib/components/ui/select'
  import { router, useForm } from '@inertiajs/svelte'

  let { user: targetUser, flash } = $props()

  const roleForm = useForm({
    user: {
      role: targetUser.role
    }
  })

  function updateRole() {
    $roleForm.patch(`/admin/users/${targetUser.id}`)
  }

  function deleteUser() {
    if (confirm(`Are you sure you want to delete ${targetUser.email}?`)) {
      router.delete(`/admin/users/${targetUser.id}`)
    }
  }

  function impersonate() {
    router.post('/admin/impersonations', { user_id: targetUser.id })
  }
</script>

<AdminLayout {flash}>
  {#snippet children()}
    <div class="space-y-6">
      <div class="flex items-center justify-between">
        <h1 class="text-3xl font-bold text-gray-900">User Details</h1>
        <Button variant="outline" on:click={() => router.visit('/admin/users')}>
          ← Back to Users
        </Button>
      </div>

      <div class="grid grid-cols-1 lg:grid-cols-3 gap-6">
        <div class="lg:col-span-2 space-y-6">
          <Card>
            <CardHeader>
              <CardTitle>User Information</CardTitle>
            </CardHeader>
            <CardContent class="space-y-4">
              <div>
                <Label class="text-gray-600">Name</Label>
                <p class="text-gray-900 font-medium">{targetUser.name || '—'}</p>
              </div>
              <div>
                <Label class="text-gray-600">Email</Label>
                <p class="text-gray-900 font-medium">{targetUser.email}</p>
              </div>
              <div>
                <Label class="text-gray-600">Account</Label>
                <p class="text-gray-900 font-medium">{targetUser.account?.name || '—'}</p>
              </div>
              <div>
                <Label class="text-gray-600">Role</Label>
                <Badge variant={targetUser.role === 'owner' ? 'default' : 'secondary'}>
                  {targetUser.role}
                </Badge>
              </div>
            </CardContent>
          </Card>

          <Card>
            <CardHeader>
              <CardTitle>Update Role</CardTitle>
            </CardHeader>
            <CardContent>
              <form on:submit|preventDefault={updateRole} class="space-y-4">
                <div class="space-y-2">
                  <Label for="role">Role</Label>
                  <Select
                    selected={{ value: $roleForm.user.role, label: $roleForm.user.role }}
                    onSelectedChange={(selected) => {
                      $roleForm.user.role = selected.value
                    }}
                  >
                    <SelectTrigger id="role">
                      <SelectValue placeholder="Select role" />
                    </SelectTrigger>
                    <SelectContent>
                      <SelectItem value="member">member</SelectItem>
                      <SelectItem value="admin">admin</SelectItem>
                      <SelectItem value="owner">owner</SelectItem>
                    </SelectContent>
                  </Select>
                </div>
                <Button type="submit" disabled={$roleForm.processing}>
                  {$roleForm.processing ? 'Updating...' : 'Update Role'}
                </Button>
              </form>
            </CardContent>
          </Card>
        </div>

        <div class="space-y-6">
          <Card>
            <CardHeader>
              <CardTitle>Actions</CardTitle>
            </CardHeader>
            <CardContent class="space-y-3">
              <Button variant="outline" class="w-full" on:click={impersonate}>
                Impersonate User
              </Button>
              <Button variant="destructive" class="w-full" on:click={deleteUser}>
                Delete User
              </Button>
            </CardContent>
          </Card>
        </div>
      </div>
    </div>
  {/snippet}
</AdminLayout>
