<script>
  import AdminLayout from '../../../components/AdminLayout.svelte'
  import { Card } from '$lib/components/ui/card'
  import { Input } from '$lib/components/ui/input'
  import { Button } from '$lib/components/ui/button'
  import { Table, TableBody, TableCell, TableHead, TableHeader, TableRow } from '$lib/components/ui/table'
  import { router } from '@inertiajs/svelte'

  let { accounts, flash, search = '' } = $props()

  let searchValue = $state(search)

  function handleSearch() {
    router.get('/admin/accounts', { search: searchValue }, { preserveState: true })
  }

  function viewAccount(accountId) {
    router.visit(`/admin/accounts/${accountId}`)
  }
</script>

<AdminLayout {flash}>
  {#snippet children()}
    <div class="space-y-6">
      <div class="flex items-center justify-between">
        <h1 class="text-3xl font-bold text-gray-900">Accounts</h1>
      </div>

      <Card>
        <div class="p-6">
          <form onsubmit={(e) => { e.preventDefault(); handleSearch(); }} class="flex gap-3 mb-6">
            <Input
              type="search"
              bind:value={searchValue}
              placeholder="Search by name or subdomain..."
              class="flex-1"
            />
            <Button type="submit">Search</Button>
          </form>

          <Table>
            <TableHeader>
              <TableRow>
                <TableHead>Name</TableHead>
                <TableHead>Subdomain</TableHead>
                <TableHead>Owner</TableHead>
                <TableHead>Users</TableHead>
                <TableHead>Actions</TableHead>
              </TableRow>
            </TableHeader>
            <TableBody>
              {#each accounts as account}
                <TableRow>
                  <TableCell class="font-medium">{account.name}</TableCell>
                  <TableCell>{account.subdomain}</TableCell>
                  <TableCell>{account.owner?.email || '—'}</TableCell>
                  <TableCell>{account.users_count || 0}</TableCell>
                  <TableCell>
                    <Button variant="ghost" size="sm" on:click={() => viewAccount(account.id)}>
                      View
                    </Button>
                  </TableCell>
                </TableRow>
              {/each}
            </TableBody>
          </Table>

          {#if accounts.length === 0}
            <div class="text-center py-8 text-gray-500">
              No accounts found.
            </div>
          {/if}
        </div>
      </Card>
    </div>
  {/snippet}
</AdminLayout>
