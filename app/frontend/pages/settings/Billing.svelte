<script>
  import SettingsLayout from '../../components/SettingsLayout.svelte'
  import { Button } from '$lib/components/ui/button'
  import { Badge } from '$lib/components/ui/badge'
  import { Alert, AlertDescription } from '$lib/components/ui/alert'

  let { user, account, impersonating, subscription } = $props()

  const canManageBilling = user.role === 'owner' || user.role === 'admin'
</script>

<SettingsLayout {user} {account} {impersonating}>
  {#snippet children()}
    <div class="px-4 py-5 sm:p-6">
      <h3 class="text-lg font-semibold text-gray-900 mb-6">Billing & Subscription</h3>

      {#if !canManageBilling}
        <Alert>
          <AlertDescription>
            Only account owners and admins can manage billing.
          </AlertDescription>
        </Alert>
      {:else if subscription}
        <div class="space-y-6">
          <div class="p-4 border border-gray-200 rounded-lg">
            <div class="flex items-center justify-between mb-4">
              <h4 class="text-base font-semibold text-gray-900">Current Plan</h4>
              <Badge variant={subscription.status === 'active' ? 'default' : 'secondary'}>
                {subscription.status}
              </Badge>
            </div>

            <div class="space-y-2 text-sm">
              <div class="flex justify-between">
                <span class="text-gray-600">Plan:</span>
                <span class="font-medium text-gray-900">{subscription.product_name || 'Pro Plan'}</span>
              </div>
              {#if subscription.current_period_end}
                <div class="flex justify-between">
                  <span class="text-gray-600">Renewal Date:</span>
                  <span class="font-medium text-gray-900">
                    {new Date(subscription.current_period_end).toLocaleDateString()}
                  </span>
                </div>
              {/if}
            </div>
          </div>

          <div class="flex gap-3">
            <Button variant="outline">Change Plan</Button>
            <Button variant="outline">Update Payment Method</Button>
            <Button variant="destructive">Cancel Subscription</Button>
          </div>
        </div>
      {:else}
        <Alert>
          <AlertDescription>
            No active subscription. Upgrade to unlock premium features.
          </AlertDescription>
        </Alert>
        <div class="mt-6">
          <Button>Upgrade Now</Button>
        </div>
      {/if}
    </div>
  {/snippet}
</SettingsLayout>
