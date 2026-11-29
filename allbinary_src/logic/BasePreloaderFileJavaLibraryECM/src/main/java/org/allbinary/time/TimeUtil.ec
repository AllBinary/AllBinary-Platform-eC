/*
 *
 * AllBinary Open License Version 1
 * Copyright (c) 2011 AllBinary
 * 
 * By agreeing to this license you and any business entity you represent are
 * legally bound to the AllBinary Open License Version 1 legal agreement.
 * 
 * You may obtain the AllBinary Open License Version 1 legal agreement from
 * AllBinary or the root directory of AllBinary's AllBinary Platform repository.
 * 
 * Created By: Travis Berthelot
 *  
 */
// Generated Code Do Not Modify
// package org.allbinary.time
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "Calendar"

public class TimeUtil : JObject
{
public:

   TimeUtil jinit_TimeUtil_0()
   {
      jinit_JObject_0();
      return this;
   }
   virtual void setCalendar(Calendar calendar, JString yearString, JString monthString, JString dayString, JString hourString)
   {
      Integer jtemp1;
      Integer jtemp2;
      Integer jtemp3;
      Integer jtemp4;
        int year;
        int month;
        int day;
        int hour;
        jtemp1 = (Integer { }).jinit_Integer_1(yearString);
        year = jtemp1.intValue();
        jtemp2 = (Integer { }).jinit_Integer_1(monthString);
        month = jtemp2.intValue();
        jtemp3 = (Integer { }).jinit_Integer_1(dayString);
        day = jtemp3.intValue();
        jtemp4 = (Integer { }).jinit_Integer_1(hourString);
        hour = jtemp4.intValue();
        calendar.set_(year, month, day, hour, 0);
   }
   virtual void setCalendarWithTime(Calendar calendar, JString yearString, JString monthString, JString dayString, JString hourString, JString minuteString, JString secondString)
   {
      Integer jtemp5;
      Integer jtemp6;
      Integer jtemp7;
      Integer jtemp8;
      Integer jtemp9;
      Integer jtemp10;
        int year;
        int month;
        int day;
        int hour;
        int minute;
        int second;
        jtemp5 = (Integer { }).jinit_Integer_1(yearString);
        year = jtemp5.intValue();
        jtemp6 = (Integer { }).jinit_Integer_1(monthString);
        month = jtemp6.intValue();
        jtemp7 = (Integer { }).jinit_Integer_1(dayString);
        day = jtemp7.intValue();
        jtemp8 = (Integer { }).jinit_Integer_1(hourString);
        hour = jtemp8.intValue();
        jtemp9 = (Integer { }).jinit_Integer_1(minuteString);
        minute = jtemp9.intValue();
        jtemp10 = (Integer { }).jinit_Integer_1(secondString);
        second = jtemp10.intValue();
        calendar.set_(year, month, day, hour, minute, second);
   }
   virtual void setExpirationCalendar(Calendar calendar, JString yearsString, JString monthsString, JString daysString, JString hoursString, JString minutesString, JString secondsString)
   {
      Integer jtemp11;
      Integer jtemp12;
      Integer jtemp13;
      Integer jtemp14;
      Integer jtemp15;
      Integer jtemp16;
        int year;
        int month;
        int day;
        int hour;
        int minute;
        int second;
        jtemp11 = (Integer { }).jinit_Integer_1(yearsString);
        year = calendar.get_((Calendar_jclinit(), Calendar_YEAR)) + jtemp11.intValue();
        jtemp12 = (Integer { }).jinit_Integer_1(monthsString);
        month = calendar.get_((Calendar_jclinit(), Calendar_MONTH)) + jtemp12.intValue();
        jtemp13 = (Integer { }).jinit_Integer_1(daysString);
        day = calendar.get_((Calendar_jclinit(), Calendar_DAY_OF_MONTH)) + jtemp13.intValue();
        jtemp14 = (Integer { }).jinit_Integer_1(hoursString);
        hour = calendar.get_((Calendar_jclinit(), Calendar_HOUR)) + jtemp14.intValue();
        jtemp15 = (Integer { }).jinit_Integer_1(minutesString);
        minute = calendar.get_((Calendar_jclinit(), Calendar_MINUTE)) + jtemp15.intValue();
        jtemp16 = (Integer { }).jinit_Integer_1(secondsString);
        second = calendar.get_((Calendar_jclinit(), Calendar_SECOND)) + jtemp16.intValue();
        calendar.set_(year, month, day, hour, minute, second);
   }
   virtual int64 getTotalTime(JString yearString, JString monthString, JString dayString, JString hourString, JString minuteString, JString secondString)
   {
        int64 time;
        int64 timeDelta;
        time = (TimeUtil_jclinit(), TimeUtil_calendar).getTimeInMillis();
        this.setExpirationCalendar((TimeUtil_jclinit(), TimeUtil_calendar), yearString, monthString, dayString, hourString, minuteString, secondString);
        timeDelta = (TimeUtil_jclinit(), TimeUtil_calendar).getTimeInMillis();
        return timeDelta - time;
   }
};

TimeUtil TimeUtil_instance;
Calendar TimeUtil_calendar;

void TimeUtil_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   TimeUtil_instance = (TimeUtil { }).jinit_TimeUtil_0();
   
   TimeUtil_calendar = Calendar_getInstance();
}

TimeUtil TimeUtil_getInstance()
{
        return (TimeUtil_jclinit(), TimeUtil_instance);
}


