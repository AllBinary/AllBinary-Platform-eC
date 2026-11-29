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
// package org.allbinary.data.tree.dom
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "StringUtil"

public class ToDomHelper : JObject
{
public:
   ToDomHelper jinit_ToDomHelper_0()
   {
      jinit_JObject_0();
      {
      }
      return this;
   }
};


void ToDomHelper_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}

JString ToDomHelper_convertNull(JString value)
{
      StringUtil jtemp1;
        if (value == null) {
            jtemp1 = StringUtil_getInstance();
            value = jtemp1.NULL_STRING;
        }
        return value;
}


