<script>
  import AdminLayout from '../../components/AdminLayout.svelte'
  import { Card, CardContent, CardHeader, CardTitle } from '$lib/components/ui/card'

  let { stats, flash } = $props()
</script>

<AdminLayout {flash}>
  {#snippet children()}
    <div class="space-y-6">
      <h1 class="text-3xl font-bold text-gray-900">Dashboard</h1>

      <div class="grid grid-cols-1 md:grid-cols-2 lg:grid-cols-4 gap-6">
        <Card>
          <CardHeader>
            <CardTitle class="text-sm font-medium text-gray-600">Total Users</CardTitle>
          </CardHeader>
          <CardContent>
            <div class="text-3xl font-bold text-gray-900">{stats.users_count || 0}</div>
          </CardContent>
        </Card>

        <Card>
          <CardHeader>
            <CardTitle class="text-sm font-medium text-gray-600">Total Accounts</CardTitle>
          </CardHeader>
          <CardContent>
            <div class="text-3xl font-bold text-gray-900">{stats.accounts_count || 0}</div>
          </CardContent>
        </Card>

        <Card>
          <CardHeader>
            <CardTitle class="text-sm font-medium text-gray-600">Active Subscriptions</CardTitle>
          </CardHeader>
          <CardContent>
            <div class="text-3xl font-bold text-gray-900">{stats.active_subscriptions_count || 0}</div>
          </CardContent>
        </Card>

        <Card>
          <CardHeader>
            <CardTitle class="text-sm font-medium text-gray-600">Trial Subscriptions</CardTitle>
          </CardHeader>
          <CardContent>
            <div class="text-3xl font-bold text-gray-900">{stats.trial_subscriptions_count || 0}</div>
          </CardContent>
        </Card>
      </div>
    </div>
  {/snippet}
</AdminLayout>
