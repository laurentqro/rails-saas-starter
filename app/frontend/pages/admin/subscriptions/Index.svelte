<script>
  import AdminLayout from '../../../components/AdminLayout.svelte'
  import { Card } from '$lib/components/ui/card'
  import { Badge } from '$lib/components/ui/badge'
  import { Button } from '$lib/components/ui/button'
  import { Tabs, TabsContent, TabsList, TabsTrigger } from '$lib/components/ui/tabs'
  import { Table, TableBody, TableCell, TableHead, TableHeader, TableRow } from '$lib/components/ui/table'
  import { router } from '@inertiajs/svelte'

  let { subscriptions, flash, status = 'all' } = $props()

  function filterByStatus(newStatus) {
    router.get('/admin/subscriptions', { status: newStatus }, { preserveState: true })
  }
</script>

<AdminLayout {flash}>
  {#snippet children()}
    <div class="space-y-6">
      <h1 class="text-3xl font-bold text-gray-900">Subscriptions</h1>

      <Tabs value={status} onValueChange={(value) => filterByStatus(value)}>
        <TabsList>
          <TabsTrigger value="all">All</TabsTrigger>
          <TabsTrigger value="active">Active</TabsTrigger>
          <TabsTrigger value="trialing">Trialing</TabsTrigger>
          <TabsTrigger value="past_due">Past Due</TabsTrigger>
          <TabsTrigger value="canceled">Canceled</TabsTrigger>
        </TabsList>

        <TabsContent value={status} class="mt-6">
          <Card>
            <div class="p-6">
              <Table>
                <TableHeader>
                  <TableRow>
                    <TableHead>Account</TableHead>
                    <TableHead>Status</TableHead>
                    <TableHead>Product</TableHead>
                    <TableHead>Period End</TableHead>
                  </TableRow>
                </TableHeader>
                <TableBody>
                  {#each subscriptions as subscription}
                    <TableRow>
                      <TableCell class="font-medium">{subscription.account?.name || '—'}</TableCell>
                      <TableCell>
                        <Badge variant={subscription.status === 'active' ? 'default' : 'secondary'}>
                          {subscription.status}
                        </Badge>
                      </TableCell>
                      <TableCell>{subscription.product_name || '—'}</TableCell>
                      <TableCell>
                        {subscription.current_period_end
                          ? new Date(subscription.current_period_end).toLocaleDateString()
                          : '—'}
                      </TableCell>
                    </TableRow>
                  {/each}
                </TableBody>
              </Table>

              {#if subscriptions.length === 0}
                <div class="text-center py-8 text-gray-500">
                  No subscriptions found.
                </div>
              {/if}
            </div>
          </Card>
        </TabsContent>
      </Tabs>
    </div>
  {/snippet}
</AdminLayout>
