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
// package org.allbinary.media.audio
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "Controllable"
import "Player"
import "LogUtil"
import "CommonStrings"
import "TimeDelayHelper"
import "PlayerListener"
import "TimeBaseInterface"
import "TimeBase"
import "MediaException"
import "GameTickTimeDelayHelperFactory"
import "GameTickTimeDelayHelper"
import "Control"
import "Controllable2"

//BasicPlayerMIDP2
public class PlayerComposite : JObject
{
public:
   LogUtil logUtil;
   CommonStrings commonStrings;
   JObject player;
   TimeDelayHelper timeElapsedHelper;
   GameTickTimeDelayHelper gameTickTimeDelayHelper;

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "Controllable") || !strcmp(jname, "Player") || JObject::jimplements(jname);
   }

   void jfields_PlayerComposite()
   {
    this.logUtil = LogUtil_getInstance();
    this.commonStrings = CommonStrings_getInstance();
    this.timeElapsedHelper = (TimeDelayHelper { }).jinit_TimeDelayHelper_1(0);
    this.gameTickTimeDelayHelper = GameTickTimeDelayHelperFactory_getInstance();
   }
   PlayerComposite jinit_PlayerComposite_2(JObject player, int repeatTime)
   {
      jinit_JObject_0();
      jfields_PlayerComposite();
      {
        this.player = player;
        this.timeElapsedHelper.delay = repeatTime;
      }
      return this;
   }
   virtual void addPlayerListener_1_PlayerListener(JObject playerListener)
   {
        ((void (*)(void *, void *))JR_method(this.player, "addPlayerListener_1_PlayerListener"))(this.player, playerListener);
   }
   virtual void removePlayerListener_1_PlayerListener(JObject playerListener)
   {
        ((void (*)(void *, void *))JR_method(this.player, "removePlayerListener_1_PlayerListener"))(this.player, playerListener);
   }
   virtual void close_0()
   {
        ((void (*)(void *))JR_method(this.player, "close_0"))(this.player);
   }
   virtual void deallocate_0()
   {
        ((void (*)(void *))JR_method(this.player, "deallocate_0"))(this.player);
   }
   virtual JString getContentType_0()
   {
        return ((JString)((void * (*)(void *))JR_method(this.player, "getContentType_0"))(this.player));
   }
   virtual int64 getDuration_0()
   {
        return ((int64 (*)(void *))JR_method(this.player, "getDuration_0"))(this.player);
   }
   virtual int64 getMediaTime_0()
   {
        return ((int64 (*)(void *))JR_method(this.player, "getMediaTime_0"))(this.player);
   }
   virtual JObject getTimeBase()
   {
        return ((JObject)((void * (*)(void *))JR_method((((JObject)(this.player))), "getTimeBase"))((((JObject)(this.player)))));
   }
   virtual void setTimeBase(JObject timeBase)
   {
        ((void (*)(void *, void *))JR_method((((JObject)(this.player))), "setTimeBase"))((((JObject)(this.player))), timeBase);
   }
   virtual void prefetch_0()
   {
        {
            JR_Frame jtry1;
            Throwable jrethrow1 = null;
            JR_push(&jtry1);
            if (setjmp(jtry1.buf) == 0) {
            ((void (*)(void *))JR_method(this.player, "prefetch_0"))(this.player);
            JR_pop(&jtry1);
            } else {
            Throwable jcaught1 = jtry1.exception;
            if (JR_isA(jcaught1, class(Exception))) {
            Exception e = (Exception)jcaught1;
            this.logUtil.put(this.commonStrings.EXCEPTION, this, JR_lit("prefetch"), e);
            }
            else jrethrow1 = jcaught1;
            }
            if (jrethrow1 != null) JR_throw(jrethrow1);
        }
   }
   virtual void realize_0()
   {
        {
            JR_Frame jtry2;
            Throwable jrethrow2 = null;
            JR_push(&jtry2);
            if (setjmp(jtry2.buf) == 0) {
            ((void (*)(void *))JR_method(this.player, "realize_0"))(this.player);
            JR_pop(&jtry2);
            } else {
            Throwable jcaught2 = jtry2.exception;
            if (JR_isA(jcaught2, class(Exception))) {
            Exception e = (Exception)jcaught2;
            this.logUtil.put(this.commonStrings.EXCEPTION, this, JR_lit("realize"), e);
            }
            else jrethrow2 = jcaught2;
            }
            if (jrethrow2 != null) JR_throw(jrethrow2);
        }
   }
   virtual int getState_0()
   {
        return ((int (*)(void *))JR_method(this.player, "getState_0"))(this.player);
   }
   virtual void setLoopCount_1_int(int count)
   {
        ((void (*)(void *, int))JR_method(this.player, "setLoopCount_1_int"))(this.player, count);
   }
   virtual int64 setMediaTime_1_long(int64 now)
   {
        {
            JR_Frame jtry3;
            Throwable jrethrow3 = null;
            JR_push(&jtry3);
            if (setjmp(jtry3.buf) == 0) {
            { int64 jreturnValue = ((int64 (*)(void *, int64))JR_method(this.player, "setMediaTime_1_long"))(this.player, now); JR_pop(&jtry3); return jreturnValue; }
            JR_pop(&jtry3);
            } else {
            Throwable jcaught3 = jtry3.exception;
            if (JR_isA(jcaught3, class(Exception))) {
            Exception e = (Exception)jcaught3;
            this.logUtil.put(this.commonStrings.EXCEPTION, this, JR_lit("setMediaTime"), e);
            return ((int64) (-1));
            }
            else jrethrow3 = jcaught3;
            }
            if (jrethrow3 != null) JR_throw(jrethrow3);
        }
   }
   virtual void start_0()
   {
        {
            JR_Frame jtry4;
            Throwable jrethrow4 = null;
            JR_push(&jtry4);
            if (setjmp(jtry4.buf) == 0) {
            if (this.timeElapsedHelper.isTime(this.gameTickTimeDelayHelper.startTime)) {
                ((void (*)(void *))JR_method(this.player, "start_0"))(this.player);
            }
            JR_pop(&jtry4);
            } else {
            Throwable jcaught4 = jtry4.exception;
            if (JR_isA(jcaught4, class(Exception))) {
            Exception e = (Exception)jcaught4;
            this.logUtil.put(this.commonStrings.EXCEPTION, this, this.commonStrings.START_METHOD_NAME, e);
            }
            else jrethrow4 = jcaught4;
            }
            if (jrethrow4 != null) JR_throw(jrethrow4);
        }
   }
   virtual void stop_0()
   {
        {
            JR_Frame jtry5;
            Throwable jrethrow5 = null;
            JR_push(&jtry5);
            if (setjmp(jtry5.buf) == 0) {
            ((void (*)(void *))JR_method(this.player, "stop_0"))(this.player);
            JR_pop(&jtry5);
            } else {
            Throwable jcaught5 = jtry5.exception;
            if (JR_isA(jcaught5, class(Exception))) {
            Exception e = (Exception)jcaught5;
            this.logUtil.put(this.commonStrings.EXCEPTION, this, JR_lit("stop"), e);
            }
            else jrethrow5 = jcaught5;
            }
            if (jrethrow5 != null) JR_throw(jrethrow5);
        }
   }
   virtual JObject getControl_1_String(JString controlType)
   {
        return ((JObject)((void * (*)(void *, void *))JR_method(this.player, "getControl_1_String"))(this.player, controlType));
   }
   virtual JObject * getControls_0()
   {
        JR_throw((RuntimeException { }).jinit_RuntimeException_0());
   }
   virtual void setVolume(int leftVolume, int rightVolume)
   {
        JObject controllable2;
        controllable2 = (((JObject)(this.player)));
        ((void (*)(void *, int, int))JR_method(controllable2, "setVolume"))(controllable2, leftVolume, rightVolume);
   }
   virtual JObject getPlayerP()
   {
        return this.player;
   }
};


void PlayerComposite_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


