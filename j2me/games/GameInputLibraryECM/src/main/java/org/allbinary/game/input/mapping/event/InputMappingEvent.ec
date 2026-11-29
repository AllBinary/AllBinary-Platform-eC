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
// package org.allbinary.game.input.mapping.event
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "AllBinaryEventObject"
import "InputToGameKeyMapping"

public class InputMappingEvent : AllBinaryEventObject
{
public:
   InputToGameKeyMapping inputToGameKeyMapping;

   void jfields_InputMappingEvent()
   {
    this.inputToGameKeyMapping = InputToGameKeyMapping_getNullInstance();
   }
   InputMappingEvent jinit_InputMappingEvent_1(JObject anyType)
   {
      {
        jinit_AllBinaryEventObject_1(anyType);
        jfields_InputMappingEvent();
      }
      return this;
   }
   virtual void setInputToGameKeyMapping(InputToGameKeyMapping inputToGameKeyMapping)
   {
        this.inputToGameKeyMapping = inputToGameKeyMapping;
   }
   virtual InputToGameKeyMapping getInputToGameKeyMapping()
   {
        return this.inputToGameKeyMapping;
   }
};


void InputMappingEvent_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


