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
import "Input"
import "InputFactory"
import "StringUtil"

public class PCGameKey : Input
{
public:
   PCGameKey jinit_PCGameKey_2(int keyCode, JString name)
   {
      InputFactory jtemp1;
      {
        int id;
        jinit_Input_2(keyCode, name);
        id = this.getId();
        if (id >= 0) {
            jtemp1 = InputFactory_getInstance();
            jtemp1.add(id, this);
        }
      }
      return this;
   }
   virtual JString toString()
   {
        return JR_concat(JR_ofString(JR_lit("PCGameKey: ")), JR_ofString(Input::toString()));
   }
};


void PCGameKey_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}

JString PCGameKey_getString(int keyCode)
{
      InputFactory jtemp2;
      StringUtil jtemp3;
        Input input;
        jtemp2 = InputFactory_getInstance();
        input = jtemp2.getInstanceById(keyCode);
        if (input != null) {
            return input.getName();
        } else {
            jtemp3 = StringUtil_getInstance();
            return jtemp3.EMPTY_STRING;
        }
}


