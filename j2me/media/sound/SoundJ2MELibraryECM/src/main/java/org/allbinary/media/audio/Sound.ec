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
import "SoundInterface"
import "NoPlayer"
import "Player"
import "CommonStrings"
import "PreLogUtil"

public class Sound : JObject
{
public:
   JString resource;
   JObject player;

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "SoundInterface") || !strcmp(jname, "Runnable") || JObject::jimplements(jname);
   }

   void jfields_Sound()
   {
    this.player = (NoPlayer_jclinit(), NoPlayer_NO_PLAYER);
   }
   Sound jinit_Sound_1(JString resource)
   {
      jinit_JObject_0();
      jfields_Sound();
      {
        this.resource = resource;
      }
      return this;
   }
   virtual JString getResource()
   {
        return this.resource;
   }
   virtual JObject getPlayerP()
   {
        return this.player;
   }
   virtual void setPlayerP(JObject player)
   {
        this.player = player;
   }
   virtual void init()
   {
   }
   virtual int getDuration()
   {
        return -1;
   }
   virtual void run()
   {
        {
            JR_Frame jtry1;
            Throwable jrethrow1 = null;
            JR_push(&jtry1);
            if (setjmp(jtry1.buf) == 0) {
            ((void (*)(void *))JR_method(this.player, "start_0"))(this.player);
            JR_pop(&jtry1);
            } else {
            Throwable jcaught1 = jtry1.exception;
            if (JR_isA(jcaught1, class(Exception))) {
            Exception e = (Exception)jcaught1;
            CommonStrings commonStrings;
            commonStrings = CommonStrings_getInstance();
            PreLogUtil_put(commonStrings.EXCEPTION, this, commonStrings.RUN);
            }
            else jrethrow1 = jcaught1;
            }
            if (jrethrow1 != null) JR_throw(jrethrow1);
        }
   }
};


void Sound_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


