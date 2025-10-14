<script>
  import AdminLayout from '../../../components/AdminLayout.svelte'
  import { Card, CardContent, CardHeader, CardTitle } from '$lib/components/ui/card'
  import { Button } from '$lib/components/ui/button'
  import { Badge } from '$lib/components/ui/badge'
  import { Label } from '$lib/components/ui/label'
  import { router } from '@inertiajs/svelte'

  let { account, users = [], flash } = $props()

  function deleteAccount() {
    if (confirm(`Are you sure you want to delete ${account.name}?`)) {
      router.delete(`/admin/accounts/${account.id}`)
    }
  }
</script>

<AdminLayout {flash}>
  {#snippet children()}
    <div class="space-y-6">
      <div class="flex items-center justify-between">
        <h1 class="text-3xl font-bold text-gray-900">Account Details</h1>
        <Button variant="outline" on:click={() => router.visit('/admin/accounts')}>
          ← Back to Accounts
        </Button>
      </div>

      <div class="grid grid-cols-1 lg:grid-cols-3 gap-6">
        <div class="lg:col-span-2 space-y-6">
          <Card>
            <CardHeader>
              <CardTitle>Account Information</CardTitle>
            </CardHeader>
            <CardContent class="space-y-4">
              <div>
                <Label class="text-gray-600">Name</Label>
                <p class="text-gray-900 font-medium">{account.name}</p>
              </div>
              <div>
                <Label class="text-gray-600">Subdomain</Label>
                <p class="text-gray-900 font-medium">{account.subdomain}.example.com</p>
              </div>
              <div>
                <Label class="text-gray-600">Owner</Label>
                <p class="text-gray-900 font-medium">{account.owner?.email || '—'}</p>
              </div>
            </CardContent>
          </Card>

          <Card>
            <CardHeader>
              <CardTitle>Users ({users.length})</CardTitle>
            </CardHeader>
            <CardContent>
              <div class="space-y-3">
                {#each users as user}
                  <div class="flex items-center justify-between p-3 border border-gray-200 rounded-lg">
                    <div>
                      <p class="font-medium text-gray-900">{user.name || user.email}</p>
                      {#if user.name}
                        <p class="text-sm text-gray-500">{user.email}</p>
                      {/if}
                    </div>
                    <Badge variant={user.role === 'owner' ? 'default' : 'secondary'}>
                      {user.role}
                    </Badge>
                  </div>
                {/each}
              </div>

              {#if users.length === 0}
                <p class="text-gray-500 text-center py-4">No users in this account.</p>
              {/if}
            </CardContent>
          </Card>
        </div>

        <div>
          <Card>
            <CardHeader>
              <CardTitle>Actions</CardTitle>
            </CardHeader>
            <CardContent>
              <Button variant="destructive" class="w-full" on:click={deleteAccount}>
                Delete Account
              </Button>
            </CardContent>
          </Card>
        </div>
      </div>
    </div>
  {/snippet}
</AdminLayout>
