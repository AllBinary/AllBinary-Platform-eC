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
// package org.allbinary.game.input
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "PlayerGameInput"
import "GameInputProcessorInterface"
import "BasicArrayListD"
import "BasicArrayList"
import "StringMaker"

public class GameInputProcessorComposite : PlayerGameInput
{
public:
   JString name;
   JObject gameInputProcessorInterface;
   JString NAME_LABEL;

   void jfields_GameInputProcessorComposite()
   {
    this.NAME_LABEL = JR_lit(" GameInputProcessorInterface: ");
   }
   GameInputProcessorComposite jinit_GameInputProcessorComposite_2(JString name, JObject gameInputProcessorInterface)
   {
      {
        jinit_PlayerGameInput_3((BasicArrayListD { }).jinit_BasicArrayListD_0(), (BasicArrayListD { }).jinit_BasicArrayListD_0(), -1);
        jfields_GameInputProcessorComposite();
        this.name = name;
        this.gameInputProcessorInterface = gameInputProcessorInterface;
      }
      return this;
   }
   virtual void update()
   {
        {
            JR_Frame jtry1;
            Throwable jrethrow1 = null;
            JR_push(&jtry1);
            if (setjmp(jtry1.buf) == 0) {
            BasicArrayList list;
            list = this.getGameKeyEventList();
            ((void (*)(void *, void *))JR_method(this.gameInputProcessorInterface, "onInput"))(this.gameInputProcessorInterface, list);
            JR_pop(&jtry1);
            } else {
            Throwable jcaught1 = jtry1.exception;
            if (JR_isA(jcaught1, class(Exception))) {
            Exception e = (Exception)jcaught1;
            this.logUtil.put(this.commonStrings.EXCEPTION, this, this.commonStrings.UPDATE, e);
            }
            else jrethrow1 = jcaught1;
            }
            if (jrethrow1 != null) JR_throw(jrethrow1);
        }
   }
   virtual JString toString()
   {
      StringMaker jtemp1;
      StringMaker jtemp2;
      StringMaker jtemp3;
      StringMaker jtemp4;
        jtemp4 = (StringMaker { }).jinit_StringMaker_0();
        jtemp3 = jtemp4.append(PlayerGameInput::toString());
        jtemp2 = jtemp3.append(this.NAME_LABEL);
        jtemp1 = jtemp2.append(this.name);
        return jtemp1.toString();
   }
};


void GameInputProcessorComposite_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


