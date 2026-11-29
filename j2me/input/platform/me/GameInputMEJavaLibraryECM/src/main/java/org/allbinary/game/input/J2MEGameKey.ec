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
import "StringMaker"
import "StringUtil"

public class J2MEGameKey : Input
{
public:
   J2MEGameKey jinit_J2MEGameKey_2(int key, JString keyName)
   {
      {
        int id;
        jinit_Input_2(key, keyName);
        id = this.getId();
        if (id >= 0) {
            InputFactory inputFactory;
            inputFactory = InputFactory_getInstance();
            inputFactory.add(id, this);
        }
      }
      return this;
   }
   virtual JString toString()
   {
      StringMaker jtemp1;
      StringMaker jtemp2;
      StringMaker jtemp3;
        jtemp3 = (StringMaker { }).jinit_StringMaker_0();
        jtemp2 = jtemp3.append(JR_lit("J2MEGameKey: "));
        jtemp1 = jtemp2.append(Input::toString());
        return jtemp1.toString();
   }
};


void J2MEGameKey_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}

JString J2MEGameKey_getString(int keyCode)
{
      InputFactory jtemp4;
      StringUtil jtemp5;
        Input input;
        jtemp4 = InputFactory_getInstance();
        input = jtemp4.getInstanceById(keyCode);
        if (input != null) {
            return input.getName();
        } else {
            jtemp5 = StringUtil_getInstance();
            return jtemp5.EMPTY_STRING;
        }
}


