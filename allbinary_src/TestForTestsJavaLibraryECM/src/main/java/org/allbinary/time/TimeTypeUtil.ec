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

public class TimeTypeUtil : JObject
{
public:
   JString NIGHT;
   JString DAY;

   void jfields_TimeTypeUtil()
   {
    this.NIGHT = JR_lit("Night");
    this.DAY = JR_lit("Day");
   }

   TimeTypeUtil jinit_TimeTypeUtil_0()
   {
      jinit_JObject_0();
      jfields_TimeTypeUtil();
      return this;
   }
   virtual bool isNight_0()
   {
        int hoursOfDay;
        hoursOfDay = this.getHourOfDay_0();
        return hoursOfDay < 6 || hoursOfDay > 18;
   }
   virtual int getHourOfDay_0()
   {
        Calendar calendar;
        calendar = Calendar_getInstance();
        return calendar.get_((Calendar_jclinit(), Calendar_HOUR_OF_DAY));
   }
   virtual JString getNightOrDay_0()
   {
        return (this.isNight_0() ? this.NIGHT : this.DAY);
   }
   virtual int getHourOfDay_1(int64 timeInMillis)
   {
        Calendar calendar;
        calendar = Calendar_getInstance();
        calendar.setTimeInMillis(timeInMillis);
        return calendar.get_((Calendar_jclinit(), Calendar_HOUR_OF_DAY));
   }
   virtual bool isNight_1(int64 timeInMillis)
   {
        int hoursOfDay;
        hoursOfDay = this.getHourOfDay_1(timeInMillis);
        return hoursOfDay < 6 || hoursOfDay > 18;
   }
   virtual JString getNightOrDay_1(int64 timeInMillis)
   {
        return (this.isNight_1(timeInMillis) ? this.NIGHT : this.DAY);
   }
};

TimeTypeUtil TimeTypeUtil_instance;

void TimeTypeUtil_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   TimeTypeUtil_instance = (TimeTypeUtil { }).jinit_TimeTypeUtil_0();
}

TimeTypeUtil TimeTypeUtil_getInstance()
{
        return (TimeTypeUtil_jclinit(), TimeTypeUtil_instance);
}


