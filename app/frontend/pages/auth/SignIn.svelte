<script>
  import { router } from '@inertiajs/svelte'
  import { Button } from '$lib/components/ui/button'
  import { Input } from '$lib/components/ui/input'
  import { Label } from '$lib/components/ui/label'
  import { Card, CardContent, CardDescription, CardHeader, CardTitle } from '$lib/components/ui/card'
  import { Alert, AlertDescription } from '$lib/components/ui/alert'
  import { Separator } from '$lib/components/ui/separator'

  let { errors = [] } = $props()

  let email = $state('')
  let name = $state('')
  let accountName = $state('')
  let isSubmitting = $state(false)
  let emailError = $state('')

  function validateEmail(email) {
    const emailRegex = /^[^\s@]+@[^\s@]+\.[^\s@]+$/
    return emailRegex.test(email)
  }

  function handleSubmit(event) {
    event.preventDefault()

    // Reset errors
    emailError = ''

    // Validate email
    if (!email) {
      emailError = 'Email is required'
      return
    }

    if (!validateEmail(email)) {
      emailError = 'Please enter a valid email address'
      return
    }

    isSubmitting = true

    router.post('/magic_links', {
      email,
      name: name || undefined,
      account_name: accountName || undefined
    }, {
      onFinish: () => {
        isSubmitting = false
      }
    })
  }
</script>

<div class="min-h-screen flex items-center justify-center bg-gray-50 px-4 py-12">
  <div class="w-full max-w-md">
    <Card>
      <CardHeader>
        <CardTitle class="text-2xl font-bold text-center">Rails SaaS Starter</CardTitle>
        <CardDescription class="text-center">Sign in with your email to get started</CardDescription>
      </CardHeader>
      <CardContent>
        {#if errors && errors.length > 0}
          <Alert variant="destructive" class="mb-4">
            <AlertDescription>
              <p class="font-medium mb-2">
                {errors.length === 1 ? 'There was an error' : 'There were errors'} with your submission
              </p>
              <ul class="list-disc list-inside space-y-1">
                {#each errors as error, i (i)}
                  <li>{error}</li>
                {/each}
              </ul>
            </AlertDescription>
          </Alert>
        {/if}

        <form onsubmit={handleSubmit} class="space-y-6">
          <div class="space-y-2">
            <Label for="email">Email address <span class="text-red-600">*</span></Label>
            <Input
              id="email"
              type="email"
              bind:value={email}
              placeholder="you@example.com"
              required
              disabled={isSubmitting}
            />
            {#if emailError}
              <p class="text-sm text-red-600">{emailError}</p>
            {/if}
          </div>

          <div class="relative">
            <Separator />
            <div class="absolute inset-0 flex items-center justify-center">
              <span class="bg-white px-2 text-xs text-muted-foreground">
                Optional for new users
              </span>
            </div>
          </div>

          <div class="space-y-2">
            <Label for="name">Your name</Label>
            <Input
              id="name"
              type="text"
              bind:value={name}
              placeholder="John Doe"
              disabled={isSubmitting}
            />
            <p class="text-xs text-muted-foreground">
              Only needed for new accounts
            </p>
          </div>

          <div class="space-y-2">
            <Label for="account-name">Account name</Label>
            <Input
              id="account-name"
              type="text"
              bind:value={accountName}
              placeholder="My Company"
              disabled={isSubmitting}
            />
            <p class="text-xs text-muted-foreground">
              Only needed for new accounts
            </p>
          </div>

          <Button type="submit" class="w-full" disabled={isSubmitting}>
            {#if isSubmitting}
              <svg class="animate-spin -ml-1 mr-3 h-5 w-5" xmlns="http://www.w3.org/2000/svg" fill="none" viewBox="0 0 24 24">
                <circle class="opacity-25" cx="12" cy="12" r="10" stroke="currentColor" stroke-width="4"></circle>
                <path class="opacity-75" fill="currentColor" d="M4 12a8 8 0 018-8V0C5.373 0 0 5.373 0 12h4zm2 5.291A7.962 7.962 0 014 12H0c0 3.042 1.135 5.824 3 7.938l3-2.647z"></path>
              </svg>
              Sending magic link...
            {:else}
              Send magic link
            {/if}
          </Button>
        </form>

        <p class="text-xs text-center text-muted-foreground mt-6">
          We'll send you a magic link to sign in without a password
        </p>
      </CardContent>
    </Card>
  </div>
</div>
