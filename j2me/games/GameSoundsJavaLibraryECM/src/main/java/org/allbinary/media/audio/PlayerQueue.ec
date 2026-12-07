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
import "CommonStrings"
import "BasicArrayListD"
import "BasicArrayList"
import "PreLogUtil"
import "Sound"
import "NoSound"
import "StringUtil"
import "StringMaker"

public class PlayerQueue : JObject
{
public:
   CommonStrings commonStrings;
   BasicArrayList list;
   int max;

   void jfields_PlayerQueue()
   {
    this.commonStrings = CommonStrings_getInstance();
    this.list = (BasicArrayListD { }).jinit_BasicArrayListD_0();
   }
   PlayerQueue jinit_PlayerQueue_1(int max)
   {
      jinit_JObject_0();
      jfields_PlayerQueue();
      {
        this.max = max;
      }
      return this;
   }
   virtual void add(Sound sound)
   {
        {
            JR_Frame jtry1;
            Throwable jrethrow1 = null;
            JR_push(&jtry1);
            if (setjmp(jtry1.buf) == 0) {
            if (!this.list.contains(sound)) {
                this.list.add(sound);
            }
            JR_pop(&jtry1);
            } else {
            Throwable jcaught1 = jtry1.exception;
            if (JR_isA(jcaught1, class(Exception))) {
            Exception e = (Exception)jcaught1;
            PreLogUtil_put(this.commonStrings.EXCEPTION, this, this.commonStrings.ADD);
            }
            else jrethrow1 = jcaught1;
            }
            if (jrethrow1 != null) JR_throw(jrethrow1);
        }
   }
   virtual bool process()
   {
      JObject jtemp1;
      StringUtil jtemp2;
      StringMaker jtemp3;
      StringMaker jtemp4;
      StringMaker jtemp5;
        Sound sound;
        sound = NoSound_getInstance();
        {
            JR_Frame jtry2;
            Throwable jrethrow2 = null;
            JR_push(&jtry2);
            if (setjmp(jtry2.buf) == 0) {
            bool played;
            played = false;
            if (this.list.size() > 0) {
                sound = ((Sound)(this.list.removeAt(0)));
                if (sound != null) {
                    jtemp1 = sound.getPlayerP();
                    ((void (*)(void *))JR_method(jtemp1, "start"))(jtemp1);
                }
                while (this.list.size() > this.max) {
                    this.list.removeAt(0);
                }
                played = true;
            }
            { bool jreturnValue = played; JR_pop(&jtry2); return jreturnValue; }
            JR_pop(&jtry2);
            } else {
            Throwable jcaught2 = jtry2.exception;
            if (JR_isA(jcaught2, class(Exception))) {
            Exception e = (Exception)jcaught2;
            JString resource;
            jtemp2 = StringUtil_getInstance();
            resource = jtemp2.EMPTY_STRING;
            if (sound != null) {
                resource = sound.getResource();
            }
            jtemp5 = (StringMaker { }).jinit_StringMaker_0();
            jtemp4 = jtemp5.append(this.commonStrings.EXCEPTION_LABEL);
            jtemp3 = jtemp4.append(resource);
            PreLogUtil_put(jtemp3.toString(), this, this.commonStrings.PROCESS);
            return false;
            }
            else jrethrow2 = jcaught2;
            }
            if (jrethrow2 != null) JR_throw(jrethrow2);
        }
   }
   virtual void clear()
   {
        this.list.clear();
   }
   virtual JString toString()
   {
      StringMaker jtemp6;
      StringMaker jtemp7;
      StringMaker jtemp8;
        jtemp8 = (StringMaker { }).jinit_StringMaker_0();
        jtemp7 = jtemp8.append((PlayerQueue_jclinit(), PlayerQueue_TOTAL));
        jtemp6 = jtemp7.appendint(this.list.size());
        return jtemp6.toString();
   }
};

JString PlayerQueue_TOTAL;

void PlayerQueue_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   PlayerQueue_TOTAL = JR_lit("Sounds In Queue: ");
}


