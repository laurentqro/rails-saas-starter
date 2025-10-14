<script>
  import { useForm } from '@inertiajs/svelte'
  import SettingsLayout from '../../components/SettingsLayout.svelte'
  import { Checkbox } from '$lib/components/ui/checkbox'
  import { Label } from '$lib/components/ui/label'
  import { Alert, AlertDescription } from '$lib/components/ui/alert'

  let { user, account, impersonating } = $props()

  const form = useForm({
    user: {
      email_lifecycle_notifications: user.email_lifecycle_notifications
    }
  })

  function handleToggle() {
    $form.patch('/settings/notifications', {
      preserveScroll: true,
      onSuccess: () => {
        // Flash message will be handled by the server
      }
    })
  }
</script>

<SettingsLayout {user} {account} {impersonating}>
  {#snippet children()}
    <div class="px-4 py-5 sm:p-6">
      <h3 class="text-lg font-semibold text-gray-900 mb-6">Email Notifications</h3>

      <div class="space-y-6">
        <!-- Security Emails Section -->
        <div>
          <h4 class="text-base font-semibold text-gray-900 mb-3">Security Notifications</h4>
          <p class="text-sm text-gray-600 mb-4">
            Security emails are always sent to protect your account. These include notifications about password changes, suspicious logins, and account deletion requests.
          </p>
          <Alert>
            <div class="flex items-start">
              <svg class="w-5 h-5 text-blue-600 mr-2 mt-0.5 flex-shrink-0" fill="currentColor" viewBox="0 0 20 20">
                <path fill-rule="evenodd" d="M5 9V7a5 5 0 0110 0v2a2 2 0 012 2v5a2 2 0 01-2 2H5a2 2 0 01-2-2v-5a2 2 0 012-2zm8-2v2H7V7a3 3 0 016 0z" clip-rule="evenodd"></path>
              </svg>
              <AlertDescription class="font-medium">Always enabled for your security</AlertDescription>
            </div>
          </Alert>
        </div>

        <!-- Lifecycle Emails Section -->
        <div class="pt-6 border-t border-gray-200">
          <h4 class="text-base font-semibold text-gray-900 mb-3">Account Activity Notifications</h4>
          <p class="text-sm text-gray-600 mb-4">
            Receive emails about account activity such as welcome messages, invitations, and role changes.
          </p>

          <div class="flex items-start space-x-3">
            <Checkbox
              id="lifecycle"
              checked={$form.user.email_lifecycle_notifications}
              onCheckedChange={(checked) => {
                $form.user.email_lifecycle_notifications = checked
                handleToggle()
              }}
              disabled={$form.processing}
            />
            <div class="flex-1">
              <Label for="lifecycle" class="text-sm font-medium text-gray-900 cursor-pointer">
                Send me account activity notifications
              </Label>
              <div class="mt-3 text-sm text-gray-500">
                <p class="mb-2">This includes:</p>
                <ul class="list-disc list-inside space-y-1 ml-2">
                  <li>Welcome emails</li>
                  <li>Team invitations</li>
                  <li>Role changes</li>
                </ul>
              </div>
            </div>
          </div>
        </div>
      </div>
    </div>
  {/snippet}
</SettingsLayout>
