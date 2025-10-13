<script>
  import { useForm } from '@inertiajs/svelte'
  import SettingsLayout from '../../components/SettingsLayout.svelte'

  let { user } = $props()

  // Placeholder preferences (will be moved to database in future)
  const form = useForm({
    email_notifications: true,
    marketing_emails: false,
    product_updates: true,
    security_alerts: true
  })

  function submit(e) {
    e.preventDefault()
    // TODO: Will implement actual save in future task
    alert('Notification preferences saved (placeholder)')
  }
</script>

<SettingsLayout>
  {#snippet children()}
    <div class="px-4 py-5 sm:p-6">
      <h3 class="text-lg font-semibold text-gray-900 mb-6">Notification Preferences</h3>

      <form onsubmit={submit}>
        <div class="space-y-6">
          <!-- Email Notifications -->
          <div class="flex items-start">
            <div class="flex items-center h-5">
              <input
                type="checkbox"
                id="email_notifications"
                bind:checked={$form.email_notifications}
                class="h-4 w-4 text-blue-600 border-gray-300 rounded focus:ring-blue-500"
              />
            </div>
            <div class="ml-3 text-sm">
              <label for="email_notifications" class="font-medium text-gray-700">
                Email Notifications
              </label>
              <p class="text-gray-500">Receive email notifications for important account activity</p>
            </div>
          </div>

          <!-- Marketing Emails -->
          <div class="flex items-start">
            <div class="flex items-center h-5">
              <input
                type="checkbox"
                id="marketing_emails"
                bind:checked={$form.marketing_emails}
                class="h-4 w-4 text-blue-600 border-gray-300 rounded focus:ring-blue-500"
              />
            </div>
            <div class="ml-3 text-sm">
              <label for="marketing_emails" class="font-medium text-gray-700">
                Marketing Emails
              </label>
              <p class="text-gray-500">Receive promotional emails and special offers</p>
            </div>
          </div>

          <!-- Product Updates -->
          <div class="flex items-start">
            <div class="flex items-center h-5">
              <input
                type="checkbox"
                id="product_updates"
                bind:checked={$form.product_updates}
                class="h-4 w-4 text-blue-600 border-gray-300 rounded focus:ring-blue-500"
              />
            </div>
            <div class="ml-3 text-sm">
              <label for="product_updates" class="font-medium text-gray-700">
                Product Updates
              </label>
              <p class="text-gray-500">Get notified about new features and improvements</p>
            </div>
          </div>

          <!-- Security Alerts -->
          <div class="flex items-start">
            <div class="flex items-center h-5">
              <input
                type="checkbox"
                id="security_alerts"
                bind:checked={$form.security_alerts}
                disabled
                class="h-4 w-4 text-blue-600 border-gray-300 rounded focus:ring-blue-500 disabled:opacity-50"
              />
            </div>
            <div class="ml-3 text-sm">
              <label for="security_alerts" class="font-medium text-gray-700">
                Security Alerts <span class="text-gray-500">(Required)</span>
              </label>
              <p class="text-gray-500">Critical security notifications cannot be disabled</p>
            </div>
          </div>
        </div>

        <div class="mt-6 flex justify-end">
          <button
            type="submit"
            disabled={$form.processing}
            class="px-4 py-2 bg-blue-600 text-white rounded-lg hover:bg-blue-700 focus:outline-none focus:ring-2 focus:ring-blue-500 focus:ring-offset-2 disabled:opacity-50 disabled:cursor-not-allowed"
          >
            {$form.processing ? 'Saving...' : 'Save Preferences'}
          </button>
        </div>
      </form>

      <div class="mt-6 bg-blue-50 border border-blue-200 rounded-lg p-4">
        <p class="text-sm text-blue-800">
          <strong>Note:</strong> Notification preferences are currently stored in the browser. Database persistence will be added in a future update.
        </p>
      </div>
    </div>
  {/snippet}
</SettingsLayout>
