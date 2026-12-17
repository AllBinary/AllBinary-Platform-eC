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
import "CommonStrings"
import "SmallIntegerSingletonFactory"
import "Input"
import "StringMaker"

public class InputFactory : JObject
{
public:
   LogUtil logUtil;
   CommonStrings commonStrings;
   JString KEY_CODE_LABEL;
   JString DEVICE_ID_LABEL;
   int MAX;
   Input * inputIntegerArray;
   Input NO_INPUT;

   void jfields_InputFactory()
   {
      SmallIntegerSingletonFactory jtemp3;
    this.logUtil = LogUtil_getInstance();
    this.commonStrings = CommonStrings_getInstance();
    this.KEY_CODE_LABEL = JR_lit("KeyCode: ");
    this.DEVICE_ID_LABEL = JR_lit("DeviceId: ");
    jtemp3 = SmallIntegerSingletonFactory_getInstance();
    this.MAX = jtemp3.getMin();
    this.inputIntegerArray = ((Input *) JR_newArray(sizeof(Input), this.MAX));
    this.NO_INPUT = (Input { }).jinit_Input_2(0, this.commonStrings.UNKNOWN);
   }
   InputFactory jinit_InputFactory_0()
   {
      jinit_JObject_0();
      jfields_InputFactory();
      {
        int size;
        size = JR_len(this.inputIntegerArray);
        { int index; for (index = 0; index < size; index++) {
            this.inputIntegerArray[JR_index((void *)(this.inputIntegerArray), index)] = this.NO_INPUT;
        } }
      }
      return this;
   }
   virtual void add(int id, Input input)
   {
        this.inputIntegerArray[JR_index((void *)(this.inputIntegerArray), id)] = input;
   }
   virtual Input getInstanceById(int id)
   {
      StringMaker jtemp4;
      StringMaker jtemp5;
      StringMaker jtemp6;
        if (id < 0) {
            id = -id;
        }
        if (id > JR_len(this.inputIntegerArray)) {
            jtemp6 = (StringMaker { }).jinit_StringMaker_0();
            jtemp5 = jtemp6.append(JR_lit("Warning id: "));
            jtemp4 = jtemp5.appendint(id);
            this.logUtil.putF(jtemp4.toString(), this, this.commonStrings.GET_INSTANCE);
            return this.NO_INPUT;
        }
        return this.inputIntegerArray[JR_index((void *)(this.inputIntegerArray), id)];
   }
};

JObject InputFactory_instance;

void InputFactory_jclinit()
{
   static bool jdone = false;
      NullUtil jtemp1;
   if (jdone) return;
   jdone = true;
   jtemp1 = NullUtil_getInstance();
    
   InputFactory_instance = jtemp1.NULL_OBJECT;
}

InputFactory InputFactory_getInstance()
{
      NullUtil jtemp2;
        jtemp2 = NullUtil_getInstance();
        if ((InputFactory_jclinit(), InputFactory_instance) == jtemp2.NULL_OBJECT) {
            InputFactory_instance = (InputFactory { }).jinit_InputFactory_0();
        }
        return ((InputFactory)((InputFactory_jclinit(), InputFactory_instance)));
}


