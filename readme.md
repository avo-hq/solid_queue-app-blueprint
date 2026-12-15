# Solid Queue for Avo 4

Monitor jobs, queues, processes, recurring tasks and batches from Avo. Tested with Rails 8.1.4.1, Solid Queue 1.7.2 and Avo 4.5.20. You don't need to install Mission Control.

## Install

1. [Set up Solid Queue](https://github.com/rails/solid_queue#installation) in the environment you want to inspect. Make sure the queue schema is loaded and `config.active_job.queue_adapter = :solid_queue` there. New Rails apps normally configure Solid Queue only in production.
2. Install `avo`, `pundit` and the `avo-dashboards`, `avo-menu`, `avo-scopes` and `avo-authorization` add-ons with a valid license. Run `bin/rails generate avo:install` and `bin/rails generate pundit:install` if you haven't already.
3. **Restrict Avo to trusted operators before mounting it.** Everyone admitted can read job arguments, commands and errors, and run queue actions. The supplied `SolidQueue::OperatorPolicy` disables direct edits and deletion with Pundit enabled. Adjust it if your operators have different permissions.
4. Apply the [published blueprint](https://avohq.io/blueprints/solid-queue) with `bin/rails app:template LOCATION=https://avohq.io/blueprints/solid-queue`. To try a checkout instead, use `LOCATION=/absolute/path/to/solid_queue-app-blueprint/template.rb`.
5. Merge the following settings into `Avo.configure` in `config/initializers/avo.rb` and restart Rails.

```ruby
config.authorization_client = :pundit
config.main_menu = -> {
  section "Solid Queue" do
    dashboard :solid_queue, label: "Overview"
    resource :solid_queue_jobs, label: "Jobs"
    resource :solid_queue_failed_executions, label: "Failed executions"
    resource :solid_queue_processes, label: "Processes"
    resource :solid_queue_recurring_tasks, label: "Recurring tasks"
    resource :solid_queue_batches, label: "Batches" if SolidQueue::Batch.migrated?
  end
}
```

Upgrading from the Avo 3 blueprint? Remove the old `queue_visibility` and `queue_clear` routes and their controllers. Remove the obsolete `Paused` scope and `FailedJobs` card. Review the old job, failed execution and process policies before replacing them with the shared operator policy. Rails templates don't delete old files.

## What the dashboard counts

Pending jobs are ready for a worker, even on paused queues. In progress means a worker claimed the job. Scheduled jobs are waiting for the dispatcher. Blocked jobs are waiting for a concurrency slot. Finished counts only records Solid Queue still retains.

1. Pause or resume a queue from Overview. **Clear pending** discards ready jobs only. A paused queue stays visible even when empty.
2. Filter Jobs by queue, class or state. Dispatch makes scheduled jobs due on the next dispatcher pass and respects concurrency limits. Discard skips in-progress and finished jobs.
3. Select failed executions to retry or discard them. Open a failure for its backtrace.
4. Use Enqueue now to run a recurring task without changing its schedule. Start `bin/jobs` to register configured tasks and processes.

To check the Pending and Scheduled tabs in a fresh development app with an empty queue and workers stopped, run `bin/rails runner --skip-executor /absolute/path/to/solid_queue-app-blueprint/test/job_states.rb`. The check rolls back its jobs.

## Screenshots

![Overview](./screenshots/dashboard.png)
![Jobs](./screenshots/jobs.png)
![Failed executions](./screenshots/failed_executions.png)
![Processes](./screenshots/processes.png)
![Recurring tasks](./screenshots/recurring_tasks.png)
![Batches](./screenshots/batches.png)
