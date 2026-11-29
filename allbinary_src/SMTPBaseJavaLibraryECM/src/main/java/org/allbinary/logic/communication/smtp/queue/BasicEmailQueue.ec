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
// package org.allbinary.logic.communication.smtp.queue
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "BasicQueue"
import "EmailQueueInterface"
import "LogUtil"
import "EmailInterface"
import "LogConfigTypes"
import "LogConfigTypeFactory"
import "Transport"

public class BasicEmailQueue : BasicQueue
{
public:
   LogUtil logUtil;

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "EmailQueueInterface") || BasicQueue::jimplements(jname);
   }

   void jfields_BasicEmailQueue()
   {
    this.logUtil = LogUtil_getInstance();
   }
   BasicEmailQueue jinit_BasicEmailQueue_0()
   {
      jinit_BasicQueue_0();
      jfields_BasicEmailQueue();
      {
      }
      return this;
   }
   virtual bool offer(JObject emailInterface)
   {
        this.offer(((JObject)(emailInterface)));
        this.post(emailInterface);
        return true;
   }
   void remove_1(JObject emailInterface)
   {
        this.remove(((JObject)(emailInterface)));
   }
   virtual JObject remove()
   {
        return null;
   }
   void post(JObject emailInterface)
   {
        if (this.send(emailInterface)) {
            this.remove_1(emailInterface);
            this.processAllUnsent();
        }
   }
   virtual void processAllUnsent()
   {
        int size;
        size = this.queueVector.size();
        { int index; for (index = 0; index < size; index++) {
            JObject emailInterface;
            emailInterface = ((JObject)(this.queueVector.get_(index)));
            if (this.send(emailInterface)) {
                this.remove_1(emailInterface);
                this.processAllUnsent();
            }
        } }
   }
   bool send(JObject emailInterface)
   {
      LogConfigTypeFactory jtemp1;
      LogConfigTypeFactory jtemp2;
      LogConfigTypeFactory jtemp3;
        {
            JR_Frame jtry1;
            Throwable jrethrow1 = null;
            JR_push(&jtry1);
            if (setjmp(jtry1.buf) == 0) {
            jtemp1 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp1.EMAILLOGGING)) {
                this.logUtil.putF(JR_concat(JR_ofString(JR_lit("Sending: ")), JR_ofString(((JString)((void * (*)(void *))JR_method(emailInterface, "log"))(emailInterface)))), this, JR_lit("send"));
            }
            Transport_send(((MimeMessage)((void * (*)(void *))JR_method(emailInterface, "getMimeMessage"))(emailInterface)));
            jtemp2 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp2.EMAILLOGGING)) {
                this.logUtil.putF(JR_concat(JR_ofString(JR_lit("Email Send Debug: ")), JR_ofString(((JString)((void * (*)(void *))JR_method(emailInterface, "getDebugInfo"))(emailInterface)))), this, JR_lit("send"));
            }
            { bool jreturnValue = true; JR_pop(&jtry1); return jreturnValue; }
            JR_pop(&jtry1);
            } else {
            Throwable jcaught1 = jtry1.exception;
            if (JR_isA(jcaught1, class(Exception))) {
            Exception e = (Exception)jcaught1;
            jtemp3 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp3.EMAILLOGGING)) {
                this.logUtil.put(JR_concat(JR_ofString(JR_lit("Failed Email Send Debug: ")), JR_ofString(((JString)((void * (*)(void *))JR_method(emailInterface, "getDebugInfo"))(emailInterface)))), this, JR_lit("send"), e);
            }
            return false;
            }
            else jrethrow1 = jcaught1;
            }
            if (jrethrow1 != null) JR_throw(jrethrow1);
        }
   }
};

BasicEmailQueue BasicEmailQueue_instance;
BasicEmailQueue BasicEmailQueue_basicEmailQueue = null;

void BasicEmailQueue_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   BasicEmailQueue_instance = (BasicEmailQueue { }).jinit_BasicEmailQueue_0();
}

// synchronized
BasicEmailQueue BasicEmailQueue_getInstance()
{
        if (BasicEmailQueue_basicEmailQueue == null) {
            BasicEmailQueue_basicEmailQueue = (BasicEmailQueue { }).jinit_BasicEmailQueue_0();
        }
        return BasicEmailQueue_basicEmailQueue;
}


