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
// package org.allbinary
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"

public class J2MEUtil : JObject
{
public:
   J2MEUtil jinit_J2MEUtil_0()
   {
      jinit_JObject_0();
      {
      }
      return this;
   }
};


void J2MEUtil_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}

bool J2MEUtil_isJ2ME()
{
        return false;
}

bool J2MEUtil_isJ2SE()
{
        return false;
}

bool J2MEUtil_isHTML()
{
        return false;
}


