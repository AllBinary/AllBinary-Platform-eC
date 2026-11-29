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
import "NullUtil"
import "LogUtil"
import "InputToGameKeyMapping"
import "PCKeyFactory"
import "GameKeyFactory"
import "BasicTouchInputFactory"
import "CommonStrings"

public class PlatformFormInputMappingFactory : JObject
{
public:
   LogUtil logUtil;
   InputToGameKeyMapping inputToGameKeyMapping;

   void jfields_PlatformFormInputMappingFactory()
   {
    this.logUtil = LogUtil_getInstance();
    this.inputToGameKeyMapping = InputToGameKeyMapping_getNullInstance();
   }

   PlatformFormInputMappingFactory jinit_PlatformFormInputMappingFactory_0()
   {
      jinit_JObject_0();
      jfields_PlatformFormInputMappingFactory();
      return this;
   }
   virtual InputToGameKeyMapping getOrCreate()
   {
        {
            JR_Frame jtry1;
            Throwable jrethrow1 = null;
            JR_push(&jtry1);
            if (setjmp(jtry1.buf) == 0) {
            if (this.inputToGameKeyMapping == InputToGameKeyMapping_getNullInstance()) {
                PCKeyFactory pcKeyFactory;
                InputToGameKeyMapping inputToGameKeyMapping;
                GameKeyFactory gameKeyFactory;
                BasicTouchInputFactory basicTouchInputFactory;
                pcKeyFactory = PCKeyFactory_getInstance();
                inputToGameKeyMapping = (InputToGameKeyMapping { }).jinit_InputToGameKeyMapping_0();
                gameKeyFactory = GameKeyFactory_getInstance();
                basicTouchInputFactory = BasicTouchInputFactory_getInstance();
                inputToGameKeyMapping.add(gameKeyFactory.UP, pcKeyFactory.DPAD_UP);
                inputToGameKeyMapping.add(gameKeyFactory.DOWN, pcKeyFactory.DPAD_DOWN);
                inputToGameKeyMapping.add(gameKeyFactory.LEFT, pcKeyFactory.DPAD_LEFT);
                inputToGameKeyMapping.add(gameKeyFactory.RIGHT, pcKeyFactory.DPAD_RIGHT);
                inputToGameKeyMapping.add(gameKeyFactory.KEY_NUM1, pcKeyFactory.ENTER);
                inputToGameKeyMapping.add(gameKeyFactory.UP, basicTouchInputFactory.UP);
                inputToGameKeyMapping.add(gameKeyFactory.LEFT, basicTouchInputFactory.LEFT);
                inputToGameKeyMapping.add(gameKeyFactory.RIGHT, basicTouchInputFactory.RIGHT);
                inputToGameKeyMapping.add(gameKeyFactory.DOWN, basicTouchInputFactory.DOWN);
                this.inputToGameKeyMapping = inputToGameKeyMapping;
            }
            JR_pop(&jtry1);
            } else {
            Throwable jcaught1 = jtry1.exception;
            if (JR_isA(jcaught1, class(Exception))) {
            Exception e = (Exception)jcaught1;
            CommonStrings commonStrings;
            commonStrings = CommonStrings_getInstance();
            this.logUtil.put(commonStrings.EXCEPTION, this, commonStrings.GET_INSTANCE, e);
            }
            else jrethrow1 = jcaught1;
            }
            if (jrethrow1 != null) JR_throw(jrethrow1);
        }
        return this.inputToGameKeyMapping;
   }
};

JObject PlatformFormInputMappingFactory_instance;

void PlatformFormInputMappingFactory_jclinit()
{
   static bool jdone = false;
      NullUtil jtemp1;
   if (jdone) return;
   jdone = true;
   jtemp1 = NullUtil_getInstance();
    
   PlatformFormInputMappingFactory_instance = jtemp1.NULL_OBJECT;
}

PlatformFormInputMappingFactory PlatformFormInputMappingFactory_getInstance()
{
      NullUtil jtemp2;
        jtemp2 = NullUtil_getInstance();
        if ((PlatformFormInputMappingFactory_jclinit(), PlatformFormInputMappingFactory_instance) == jtemp2.NULL_OBJECT) {
            PlatformFormInputMappingFactory_instance = (PlatformFormInputMappingFactory { }).jinit_PlatformFormInputMappingFactory_0();
        }
        return ((PlatformFormInputMappingFactory)((PlatformFormInputMappingFactory_jclinit(), PlatformFormInputMappingFactory_instance)));
}


