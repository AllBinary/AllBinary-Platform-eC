// Generated Code Do Not Modify
// package org.allbinary.time
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "LogUtil"
import "CommonStrings"
import "NullUtil"
import "ThreadObjectUtil"
import "Visitor"
import "PreLogUtil"
import "StringMaker"
import "StringUtil"
import "TimeDelayHelper"

public class StupidTimer : JObject
{
public:
   LogUtil logUtil;
   CommonStrings commonStrings;
   NullUtil nullUtil;
   ThreadObjectUtil threadObjectUtil;

   void jfields_StupidTimer()
   {
    this.logUtil = LogUtil_getInstance();
    this.commonStrings = CommonStrings_getInstance();
    this.nullUtil = NullUtil_getInstance();
    this.threadObjectUtil = ThreadObjectUtil_getInstance();
   }

   StupidTimer jinit_StupidTimer_0()
   {
      jinit_JObject_0();
      jfields_StupidTimer();
      return this;
   }
   bool visitBool(Visitor visitorInterface)
   {
        Boolean result;
        bool result2;
        result = ((Boolean)(visitorInterface.visit(this.nullUtil.NULL_OBJECT)));
        result2 = result.booleanValue();
        return result2;
   }
   virtual void visit(Visitor visitorInterface, TimeDelayHelper timeDelayHelper)
   {
      StringMaker jtemp1;
      StringMaker jtemp2;
      StringMaker jtemp3;
      StringUtil jtemp4;
      StringMaker jtemp5;
      StringMaker jtemp6;
      StringMaker jtemp7;
      StringMaker jtemp8;
      StringMaker jtemp9;
      StringMaker jtemp10;
      StringUtil jtemp11;
        bool tookTooLong;
        JString WAITING_FOR;
        int index;
        tookTooLong = false;
        WAITING_FOR = JR_lit("Waiting for: ");
        jtemp4 = StringUtil_getInstance();
        jtemp3 = (StringMaker { }).jinit_StringMaker_0();
        jtemp2 = jtemp3.append(WAITING_FOR);
        jtemp1 = jtemp2.append(jtemp4.toString1(visitorInterface));
        PreLogUtil_put(jtemp1.toString(), this, this.commonStrings.VISIT);
        index = 0;
        while (this.visitBool(visitorInterface)) {
            if (index % 10 == 0) {
                jtemp7 = (StringMaker { }).jinit_StringMaker_0();
                jtemp6 = jtemp7.append(WAITING_FOR);
                jtemp5 = jtemp6.appendint(index);
                PreLogUtil_put(jtemp5.toString(), this, this.commonStrings.VISIT);
            }
            index++;
            JR_monitorEnter((JObject)(void *)(this));
            {
                this.threadObjectUtil.waitObjectFor(this, 1800);
            }
            JR_monitorExit((JObject)(void *)(this));
            if (timeDelayHelper.isTimeTNT()) {
                tookTooLong = 1;
                break;
            }
        }
        if (tookTooLong) {
            jtemp11 = StringUtil_getInstance();
            jtemp10 = (StringMaker { }).jinit_StringMaker_0();
            jtemp9 = jtemp10.append(JR_lit("Took Too Long: "));
            jtemp8 = jtemp9.append(jtemp11.toString1(visitorInterface));
            this.logUtil.put(this.commonStrings.EXCEPTION, this, this.commonStrings.VISIT, (Exception { }).jinit_Exception_1(jtemp8.toString()));
        } else {
            PreLogUtil_put(timeDelayHelper.toString(), this, this.commonStrings.VISIT);
        }
   }
   virtual void stopWaiting()
   {
        JR_monitorEnter((JObject)(void *)(this));
        {
            this.threadObjectUtil.notifyObject(this);
        }
        JR_monitorExit((JObject)(void *)(this));
   }
};


void StupidTimer_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


