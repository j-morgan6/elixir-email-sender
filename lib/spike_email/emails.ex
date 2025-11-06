defmodule SpikeEmail.Emails do
  import Swoosh.Email

  def simple_text_email(to_email, subject, message) do
    new()
    |> to(to_email)
    |> from({"Test App", "onboarding@resend.dev"})
    |> subject(subject)
    |> text_body(message)
  end

  def welcome_email(recipient_email, recipient_name) do
    new()
    |> to({recipient_name, recipient_email})
    |> from({"MyApp", "noreply@myapp.com"})
    |> subject("Welcome to MyApp!")
    |> html_body(welcome_html(recipient_name))
    |> text_body("Welcome #{recipient_name}! Thanks for joining MyApp!")
  end

  defp welcome_html(name) do
    """
    <!DOCTYPE html>
    <html>
    <head>
      <style>
        body { font-family: Arial, sans-serif; }
        .container { max-width: 600px; margin: 0 auto; padding: 20px; }
        .header { background-color: #4F46E5; color: white; padding: 30px; text-align: center; }
        .content { padding: 30px; background: white; }
        .button {
          display: inline-block;
          padding: 12px 30px;
          background-color: #4F46E5;
          color: white;
          text-decoration: none;
          border-radius: 5px;
        }
      </style>
    </head>
    <body>
      <div class="container">
        <div class="header">
          <h1>Welcome #{name}!</h1>
        </div>
        <div class="content">
          <p>Hi #{name},</p>
          <p>Thanks for joining MyApp. We're excited to have you!</p>
          <p style="text-align: center; margin: 30px 0;">
            <a href="https://myapp.com/dashboard" class="button">Get Started</a>
          </p>
        </div>
      </div>
    </body>
    </html>
    """
  end

  def blog_announcement_email(to_email) do
    new()
    |> to(to_email)
    |> from({"Joser", "news@joser.ca"})
    |> subject("New Blog Post Tonight!")
    |> html_body(blog_announcement_html())
    |> text_body("Hey! I'm publishing a new blog post tonight. Check it out at https://joser.ca")
  end

  defp blog_announcement_html do
  """
  <!DOCTYPE html>
  <html>
  <head>
    <style>
      body {
        font-family: -apple-system, BlinkMacSystemFont, 'Segoe UI', Arial, sans-serif;
        background-color: #f5f5f5;
        margin: 0;
        padding: 0;
      }
      .container {
        max-width: 600px;
        margin: 40px auto;
        background-color: white;
        border-radius: 8px;
        overflow: hidden;
        box-shadow: 0 2px 8px rgba(0,0,0,0.1);
      }
      .header {
        background-color: #2563eb;
        color: white;
        padding: 40px 30px;
        text-align: center;
      }
      .header h1 {
        margin: 0;
        font-size: 28px;
        font-weight: 600;
      }
      .content {
        padding: 40px 30px;
        color: #333;
        line-height: 1.6;
      }
      .content p {
        font-size: 16px;
        margin: 0 0 20px 0;
      }
      .button-container {
        text-align: center;
        margin: 35px 0;
      }
      .button {
        display: inline-block;
        padding: 14px 32px;
        background-color: #2563eb;
        color: white;
        text-decoration: none;
        border-radius: 6px;
        font-weight: 500;
        font-size: 16px;
      }
      .footer {
        text-align: center;
        padding: 20px;
        color: #666;
        font-size: 14px;
      }
    </style>
  </head>
  <body>
    <div class="container">
      <div class="header">
        <h1>New Post Tonight</h1>
      </div>
      <div class="content">
        <p>Hey there,</p>
        <p>I'm excited to share that I'll be publishing a new blog post tonight. I've been working on something I think you'll find interesting.</p>
        <p>Head over to my blog to check it out when it goes live!</p>
        <div class="button-container">
          <a href="https://joser.ca" class="button">Visit joser.ca</a>
        </div>
      </div>
      <div class="footer">
        <p>Thanks for reading!</p>
      </div>
    </div>
  </body>
  </html>
  """
  end
end
