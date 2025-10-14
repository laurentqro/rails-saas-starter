<script>
  import { page } from '@inertiajs/svelte'
  import Header from '../components/Header.svelte'
  import { Card, CardContent, CardDescription, CardHeader, CardTitle } from '$lib/components/ui/card'
  import { Alert, AlertDescription } from '$lib/components/ui/alert'

  const user = $derived($page.props.current_user)
  const account = $derived($page.props.current_account)
  const flash = $derived($page.props.flash)
</script>

<div class="min-h-screen bg-gray-50">
  <Header />

  <div class="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8 py-8">
    {#if flash?.notice}
      <Alert class="mb-6">
        <AlertDescription>{flash.notice}</AlertDescription>
      </Alert>
    {/if}

    <div class="space-y-6">
      <div>
        <h1 class="text-3xl font-bold text-gray-900">Dashboard</h1>
        <p class="text-gray-600 mt-2">Welcome back, {user.name || user.email}!</p>
      </div>

      <div class="grid grid-cols-1 md:grid-cols-2 lg:grid-cols-3 gap-6">
        <Card>
          <CardHeader>
            <CardTitle>Getting Started</CardTitle>
            <CardDescription>Learn how to use the platform</CardDescription>
          </CardHeader>
          <CardContent>
            <p class="text-sm text-gray-600">
              Check out our documentation to get started with building your SaaS application.
            </p>
          </CardContent>
        </Card>

        <Card>
          <CardHeader>
            <CardTitle>Your Account</CardTitle>
            <CardDescription>{account.name}</CardDescription>
          </CardHeader>
          <CardContent>
            <p class="text-sm text-gray-600">
              Manage your account settings and team members from the settings page.
            </p>
          </CardContent>
        </Card>

        <Card>
          <CardHeader>
            <CardTitle>Quick Actions</CardTitle>
            <CardDescription>Common tasks</CardDescription>
          </CardHeader>
          <CardContent class="space-y-2">
            <a href="/settings/team" class="block text-sm text-blue-600 hover:text-blue-800">
              Invite team members →
            </a>
            <a href="/settings/billing" class="block text-sm text-blue-600 hover:text-blue-800">
              Manage billing →
            </a>
            <a href="/settings/profile" class="block text-sm text-blue-600 hover:text-blue-800">
              Update profile →
            </a>
          </CardContent>
        </Card>
      </div>
    </div>
  </div>
</div>
