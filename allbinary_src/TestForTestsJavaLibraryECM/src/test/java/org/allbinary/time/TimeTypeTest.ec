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
import "TimeTypeUtil"
import "Assertions"

public class TimeTypeTest : JObject
{
public:

   TimeTypeTest jinit_TimeTypeTest_0()
   {
      jinit_JObject_0();
      return this;
   }
   virtual void isNight_returnsTrue_for_hours_less_than_6()
   {
        /* Otherwise - statement - ForEachStmt */
   }
   virtual void isNight_returnsTrue_for_hours_greater_than_18()
   {
        /* Otherwise - statement - ForEachStmt */
   }
   virtual void isNight_returnsFalse_for_boundary_hours_6_and_18()
   {
        /* Otherwise - statement - ForEachStmt */
   }
   virtual void getNightOrDay_returns_expected_label()
   {
        TimeTypeUtil nightUtil;
        TimeTypeUtil dayUtil;
        nightUtil = (TimeTypeTest_TestableTimeTypeUtil { }).jinit_TimeTypeTest_TestableTimeTypeUtil_1(0);
        Assertions_assertEquals(nightUtil.NIGHT, nightUtil.getNightOrDay_0());
        dayUtil = (TimeTypeTest_TestableTimeTypeUtil { }).jinit_TimeTypeTest_TestableTimeTypeUtil_1(12);
        Assertions_assertEquals(dayUtil.DAY, dayUtil.getNightOrDay_0());
   }
   virtual void getHourOfDay_long_converts_epoch_to_local_hour()
   {
        TimeTypeUtil util;
        util = (TimeTypeUtil { }).jinit_TimeTypeUtil_0();
        /* Otherwise - statement - ForEachStmt */
   }
   virtual void isNight_long_expected_ranges()
   {
        TimeTypeUtil util;
        util = (TimeTypeUtil { }).jinit_TimeTypeUtil_0();
        /* Otherwise - statement - ForEachStmt */
        /* Otherwise - statement - ForEachStmt */
   }
   virtual void getNightOrDay_long_consistency()
   {
        TimeTypeUtil util;
        int64 nightMillis;
        int64 dayMillis;
        util = (TimeTypeUtil { }).jinit_TimeTypeUtil_0();
        nightMillis = TimeTypeTest_millisForHourLocal(0);
        dayMillis = TimeTypeTest_millisForHourLocal(12);
        Assertions_assertEquals(util.NIGHT, util.getNightOrDay_1(nightMillis));
        Assertions_assertEquals(util.DAY, util.getNightOrDay_1(dayMillis));
   }
   virtual void boundaries_day_for_long_based_api()
   {
        TimeTypeUtil util;
        util = (TimeTypeUtil { }).jinit_TimeTypeUtil_0();
        /* Otherwise - statement - ForEachStmt */
   }
   virtual void constants_accessible_and_stable()
   {
        TimeTypeUtil util;
        util = (TimeTypeUtil { }).jinit_TimeTypeUtil_0();
        Assertions_assertEquals(JR_lit("Night"), util.NIGHT);
        Assertions_assertEquals(JR_lit("Day"), util.DAY);
   }
   virtual void getInstance_returns_same_singleton()
   {
        TimeTypeUtil a;
        TimeTypeUtil b;
        a = TimeTypeUtil_getInstance();
        b = TimeTypeUtil_getInstance();
        Assertions_assertSame(a, b);
   }
};


void TimeTypeTest_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}

int64 TimeTypeTest_millisForHourLocal(int hour)
{
        Calendar cal;
        cal = Calendar_getInstance();
        cal.set__2((Calendar_jclinit(), Calendar_HOUR_OF_DAY), hour);
        cal.set__2((Calendar_jclinit(), Calendar_MINUTE), 0);
        cal.set__2((Calendar_jclinit(), Calendar_SECOND), 0);
        cal.set__2((Calendar_jclinit(), Calendar_MILLISECOND), 0);
        return cal.getTimeInMillis();
}

public class TimeTypeTest_TestableTimeTypeUtil : TimeTypeUtil
{
public:
   int hour;
   TimeTypeTest_TestableTimeTypeUtil jinit_TimeTypeTest_TestableTimeTypeUtil_1(int hour)
   {
      jinit_TimeTypeUtil_0();
      {
            this.hour = hour;
      }
      return this;
   }
   virtual int getHourOfDay()
   {
            return this.hour;
   }
};


void TimeTypeTest_TestableTimeTypeUtil_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


