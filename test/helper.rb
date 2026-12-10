# frozen_string_literal: true
$:.unshift(File.join(File.dirname(__FILE__), '..', 'lib'))
$:.unshift(File.dirname(__FILE__))

$TESTING = true

require 'rubygems'
require 'bundler'
Bundler.setup
Bundler.require
require 'test/unit'
require 'resque-multi-job-forks'
require 'timeout'

# setup redis & resque.
$redis = Redis.new(db: 1)
Resque.redis = $redis

# adds simple STDOUT logging to test workers.
# set `VERBOSE=true` when running the tests to view resques log output.
module Resque
  class Worker
    attr_accessor :start_lag

    def log_with_severity(severity, msg)
      return unless ENV['VERBOSE']
        s = severity.to_s[0].upcase
        $stderr.print "*** [#{Time.now}] [#{Process.pid}] #{self} #{s}: #{msg}\n"
      
    end

    def report_failed_job(_job, exception)
      $SEQ_WRITER.print "failed_job_#{exception.class.name.downcase.gsub('::', '_')}\n"
    end

    def fork_hijacked?
      sleep start_lag if @release_fork_limit && start_lag
      @release_fork_limit
    end
  end
end

# test job, tracks sequence.
class SequenceJob
  @queue = :jobs
  def self.perform(index)
    sleep(2)
    $SEQ_WRITER.print "work_#{index}\n"
  end
end

class QuickSequenceJob
  @queue = :jobs
  def self.perform(index)
    $SEQ_WRITER.print "work_#{index}\n"
  end
end

# test job, tracks the exception pending when it runs.
class PendingExceptionJob
  @queue = :jobs
  def self.perform(index)
    $SEQ_WRITER.print "pending_exception_#{index}_#{$!.class}\n"
  end
end


# test hooks, tracks sequence.
Resque.after_fork do
  $SEQ_WRITER.print "after_fork\n"
end

Resque.before_fork do
  $SEQ_WRITER.print "before_fork\n"
end

Resque.before_child_exit do |worker|
  $SEQ_WRITER.print "before_child_exit_#{worker.jobs_processed}\n"
end
