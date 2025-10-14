<script>
  import { Card, CardContent, CardDescription, CardHeader, CardTitle } from '$lib/components/ui/card'
  import { Alert, AlertDescription } from '$lib/components/ui/alert'

  let { email } = $props()
</script>

<div class="min-h-screen flex items-center justify-center bg-gray-50 px-4 py-12">
  <div class="w-full max-w-md">
    <Card>
      <CardHeader>
        <div class="mx-auto mb-4 flex h-12 w-12 items-center justify-center rounded-full bg-green-100">
          <svg class="h-6 w-6 text-green-600" fill="none" viewBox="0 0 24 24" stroke="currentColor">
            <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M3 8l7.89 5.26a2 2 0 002.22 0L21 8M5 19h14a2 2 0 002-2V7a2 2 0 00-2-2H5a2 2 0 00-2 2v10a2 2 0 002 2z" />
          </svg>
        </div>
        <CardTitle class="text-2xl font-bold text-center">Check your email</CardTitle>
        <CardDescription class="text-center">We sent a magic link to {email}</CardDescription>
      </CardHeader>
      <CardContent>
        <Alert>
          <AlertDescription>
            Click the link in your email to sign in. The link will expire in 15 minutes.
          </AlertDescription>
        </Alert>

        <div class="mt-6 space-y-3 text-sm text-gray-600">
          <p class="font-medium">Didn't receive the email?</p>
          <ul class="list-disc list-inside space-y-1 ml-2">
            <li>Check your spam folder</li>
            <li>Make sure you entered the correct email</li>
            <li>Try requesting a new link</li>
          </ul>
        </div>

        <div class="mt-6 text-center">
          <a href="/" class="text-sm text-blue-600 hover:text-blue-800 font-medium">
            ← Back to sign in
          </a>
        </div>
      </CardContent>
    </Card>
  </div>
</div>
