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

public class AndroidGameKey : Input
{
public:
   AndroidGameKey jinit_AndroidGameKey_2(int keyCode, JString name)
   {
      {
        InputFactory inputFactory;
        jinit_Input_2(keyCode, name);
        inputFactory = InputFactory_getInstance();
        inputFactory.inputIntegerArray[this.getId()] = this;
      }
      return this;
   }
   virtual JString toString()
   {
        return JR_concat(JR_ofString(JR_lit("AndroidGameKey: ")), JR_ofString(Input::toString()));
   }
};


void AndroidGameKey_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}

JString AndroidGameKey_getString(int keyCode)
{
      InputFactory jtemp1;
      StringUtil jtemp2;
        Input input;
        jtemp1 = InputFactory_getInstance();
        input = jtemp1.getInstanceById(keyCode);
        if (input != null) {
            return input.getName();
        } else {
            jtemp2 = StringUtil_getInstance();
            return jtemp2.EMPTY_STRING;
        }
}


