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
import "Player"
import "TimeBaseInterface"
import "Controllable2"
import "BasicArrayListD"
import "BasicArrayList"
import "TimeBase"
import "StringUtil"
import "NullControl"
import "Control"
import "PlayerListener"
import "MediaException"

//BasicPlayerMIDP2JavaLibrary
public class BasicPlayer : JObject
{
public:
   BasicArrayList listenersList;
   JObject timeBase;
   int stateP;
   int loopCountP;

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "Player") || !strcmp(jname, "TimeBaseInterface") || !strcmp(jname, "Controllable2") || !strcmp(jname, "Controllable") || JObject::jimplements(jname);
   }

   void jfields_BasicPlayer()
   {
    this.listenersList = (BasicArrayListD { }).jinit_BasicArrayListD_0();
   }
   BasicPlayer jinit_BasicPlayer_0()
   {
      jinit_JObject_0();
      jfields_BasicPlayer();
      {
        this.setLoopCount_1_int(0);
        this.setState((Player_jclinit(), Player_UNREALIZED));
      }
      return this;
   }
   virtual JString getContentType_0()
   {
      StringUtil jtemp1;
        jtemp1 = StringUtil_getInstance();
        return jtemp1.EMPTY_STRING;
   }
   virtual JObject getControl_1_String(JString controlType)
   {
        return (NullControl { }).jinit_NullControl_0();
   }
   virtual JObject * getControls_0()
   {
        return ((JObject *) JR_newArray(sizeof(JObject), 0));
   }
   virtual void close_0()
   {
   }
   virtual void addPlayerListener_1_PlayerListener(JObject playerListener)
   {
        if (!this.listenersList.contains(playerListener)) {
            this.listenersList.add(playerListener);
        }
   }
   virtual void removePlayerListener_1_PlayerListener(JObject playerListener)
   {
        this.listenersList.remove(playerListener);
   }
   virtual int getState_0()
   {
        return this.stateP;
   }
   virtual void setState(int state)
   {
        this.stateP = state;
   }
   virtual int64 getDuration_0()
   {
        return 0LL;
   }
   virtual int64 getMediaTime_0()
   {
        return 0LL;
   }
   virtual JObject getTimeBase()
   {
        return this.timeBase;
   }
   virtual void setTimeBase(JObject timeBase)
   {
        this.timeBase = timeBase;
   }
   virtual void deallocate_0()
   {
   }
   virtual void prefetch_0()
   {
   }
   virtual void realize_0()
   {
   }
   virtual void setLoopCount_1_int(int count)
   {
        this.loopCountP = count;
   }
   virtual int getLoopCount()
   {
        return this.loopCountP;
   }
   virtual int64 setMediaTime_1_long(int64 now)
   {
        return 0LL;
   }
   virtual void start_0()
   {
        this.setState((Player_jclinit(), Player_STARTED));
   }
   virtual void stop_0()
   {
        this.setState((Player_jclinit(), Player_PREFETCHED));
   }
   virtual void setVolume(int leftVolume, int rightVolume)
   {
   }
};

JString BasicPlayer_CONTROL_TYPE;

void BasicPlayer_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   BasicPlayer_CONTROL_TYPE = JR_lit("ToneControl");
}


