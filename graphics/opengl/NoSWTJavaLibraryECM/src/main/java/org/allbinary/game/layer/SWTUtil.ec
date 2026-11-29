/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2022 AllBinary 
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
// package org.allbinary.game.layer
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"

public class SWTUtil : JObject
{
public:

   SWTUtil jinit_SWTUtil_0()
   {
      jinit_JObject_0();
      return this;
   }
};

bool SWTUtil_isSWT = false;
JString SWTUtil_SWT;

void SWTUtil_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   SWTUtil_SWT = JR_lit("SWT");
}


