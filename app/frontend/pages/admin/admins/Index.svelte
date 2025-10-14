<script>
  import AdminLayout from '../../../components/AdminLayout.svelte'
  import { Card } from '$lib/components/ui/card'
  import { Button } from '$lib/components/ui/button'
  import { Input } from '$lib/components/ui/input'
  import { Label } from '$lib/components/ui/label'
  import { Table, TableBody, TableCell, TableHead, TableHeader, TableRow } from '$lib/components/ui/table'
  import { Dialog, DialogContent, DialogDescription, DialogHeader, DialogTitle, DialogTrigger } from '$lib/components/ui/dialog'
  import { router, useForm } from '@inertiajs/svelte'

  let { admins, flash, current_admin } = $props()

  const createForm = useForm({
    admin: {
      email: '',
      password: ''
    }
  })

  let dialogOpen = $state(false)

  function handleCreate() {
    $createForm.post('/admin/admins', {
      onSuccess: () => {
        dialogOpen = false
        $createForm.reset()
      }
    })
  }

  function deleteAdmin(adminId) {
    if (confirm('Are you sure you want to delete this admin?')) {
      router.delete(`/admin/admins/${adminId}`)
    }
  }
</script>

<AdminLayout {flash}>
  {#snippet children()}
    <div class="space-y-6">
      <div class="flex items-center justify-between">
        <h1 class="text-3xl font-bold text-gray-900">Admins</h1>

        <Dialog bind:open={dialogOpen}>
          <DialogTrigger asChild let:builder>
            <Button builders={[builder]}>Add Admin</Button>
          </DialogTrigger>
          <DialogContent>
            <DialogHeader>
              <DialogTitle>Create New Admin</DialogTitle>
              <DialogDescription>Add a new administrator to the system.</DialogDescription>
            </DialogHeader>
            <form onsubmit={(e) => { e.preventDefault(); handleCreate(); }} class="space-y-4">
              <div class="space-y-2">
                <Label for="email">Email</Label>
                <Input
                  id="email"
                  type="email"
                  bind:value={$createForm.admin.email}
                  placeholder="admin@example.com"
                  disabled={$createForm.processing}
                />
                {#if $createForm.errors['admin.email']}
                  <p class="text-sm text-red-600">{$createForm.errors['admin.email']}</p>
                {/if}
              </div>

              <div class="space-y-2">
                <Label for="password">Password</Label>
                <Input
                  id="password"
                  type="password"
                  bind:value={$createForm.admin.password}
                  placeholder="••••••••"
                  disabled={$createForm.processing}
                />
                {#if $createForm.errors['admin.password']}
                  <p class="text-sm text-red-600">{$createForm.errors['admin.password']}</p>
                {/if}
              </div>

              <div class="flex justify-end gap-3">
                <Button type="button" variant="outline" on:click={() => dialogOpen = false}>
                  Cancel
                </Button>
                <Button type="submit" disabled={$createForm.processing}>
                  {$createForm.processing ? 'Creating...' : 'Create Admin'}
                </Button>
              </div>
            </form>
          </DialogContent>
        </Dialog>
      </div>

      <Card>
        <div class="p-6">
          <Table>
            <TableHeader>
              <TableRow>
                <TableHead>Email</TableHead>
                <TableHead>Created</TableHead>
                <TableHead>Actions</TableHead>
              </TableRow>
            </TableHeader>
            <TableBody>
              {#each admins as admin}
                <TableRow>
                  <TableCell class="font-medium">{admin.email}</TableCell>
                  <TableCell>
                    {new Date(admin.created_at).toLocaleDateString()}
                  </TableCell>
                  <TableCell>
                    {#if admin.id !== current_admin.id}
                      <Button
                        variant="ghost"
                        size="sm"
                        on:click={() => deleteAdmin(admin.id)}
                      >
                        Delete
                      </Button>
                    {:else}
                      <span class="text-sm text-gray-500">Current admin</span>
                    {/if}
                  </TableCell>
                </TableRow>
              {/each}
            </TableBody>
          </Table>
        </div>
      </Card>
    </div>
  {/snippet}
</AdminLayout>
