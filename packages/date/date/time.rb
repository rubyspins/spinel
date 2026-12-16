# frozen_string_literal: true

# CRuby's date/time.rb defines each of these unless Time already has it.
# Spinel's builtin Time has none of the three, so they are defined outright.
# Under the run-time condition they were refused in some programs, such as
# net/http loaded before require "time" and Time.strptime (aws-sigv4's
# presign_url). A program that defines Time#to_time itself before loading
# date now has it replaced, where CRuby would keep its own.
class Time
  # call-seq:
  #    t.to_time  ->  time
  #
  # Returns self.
  def to_time
    self
  end

  # call-seq:
  #    t.to_date  ->  date
  #
  # Returns a Date object which denotes self.
  def to_date
    jd = Date.__send__(:gregorian_to_jd, year, mon, mday)
    Date.__send__(:new_from_jd, jd, Date::ITALY)
  end

  # call-seq:
  #    t.to_datetime  ->  datetime
  #
  # Returns a DateTime object which denotes self.
  def to_datetime
    jd = Date.__send__(:gregorian_to_jd, year, mon, mday)
    dt = DateTime.allocate
    dt.__send__(:_init_datetime, jd, hour, min, sec, subsec, utc_offset, Date::ITALY)
    dt
  end
end
