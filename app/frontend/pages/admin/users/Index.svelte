<script>
  import AdminLayout from '../../../components/AdminLayout.svelte'
  import { Card } from '$lib/components/ui/card'
  import { Input } from '$lib/components/ui/input'
  import { Button } from '$lib/components/ui/button'
  import { Badge } from '$lib/components/ui/badge'
  import { Table, TableBody, TableCell, TableHead, TableHeader, TableRow } from '$lib/components/ui/table'
  import { router } from '@inertiajs/svelte'

  let { users, flash, search = '' } = $props()

  let searchValue = $state(search)

  function handleSearch() {
    router.get('/admin/users', { search: searchValue }, { preserveState: true })
  }

  function viewUser(userId) {
    router.visit(`/admin/users/${userId}`)
  }
</script>

<AdminLayout {flash}>
  {#snippet children()}
    <div class="space-y-6">
      <div class="flex items-center justify-between">
        <h1 class="text-3xl font-bold text-gray-900">Users</h1>
      </div>

      <Card>
        <div class="p-6">
          <form onsubmit={(e) => { e.preventDefault(); handleSearch(); }} class="flex gap-3 mb-6">
            <Input
              type="search"
              bind:value={searchValue}
              placeholder="Search by name or email..."
              class="flex-1"
            />
            <Button type="submit">Search</Button>
          </form>

          <Table>
            <TableHeader>
              <TableRow>
                <TableHead>Name</TableHead>
                <TableHead>Email</TableHead>
                <TableHead>Account</TableHead>
                <TableHead>Role</TableHead>
                <TableHead>Actions</TableHead>
              </TableRow>
            </TableHeader>
            <TableBody>
              {#each users as user}
                <TableRow>
                  <TableCell class="font-medium">{user.name || '—'}</TableCell>
                  <TableCell>{user.email}</TableCell>
                  <TableCell>{user.account?.name || '—'}</TableCell>
                  <TableCell>
                    <Badge variant={user.role === 'owner' ? 'default' : 'secondary'}>
                      {user.role}
                    </Badge>
                  </TableCell>
                  <TableCell>
                    <Button variant="ghost" size="sm" on:click={() => viewUser(user.id)}>
                      View
                    </Button>
                  </TableCell>
                </TableRow>
              {/each}
            </TableBody>
          </Table>

          {#if users.length === 0}
            <div class="text-center py-8 text-gray-500">
              No users found.
            </div>
          {/if}
        </div>
      </Card>
    </div>
  {/snippet}
</AdminLayout>
