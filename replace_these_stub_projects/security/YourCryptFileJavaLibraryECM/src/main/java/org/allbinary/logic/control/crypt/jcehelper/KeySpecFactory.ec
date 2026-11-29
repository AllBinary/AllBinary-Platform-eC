/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2002 AllBinary 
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
// package org.allbinary.logic.control.crypt.jcehelper
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "KeySpec"

public class KeySpecFactory : JObject
{
public:
   KeySpecFactory jinit_KeySpecFactory_0()
   {
      jinit_JObject_0();
      {
      }
      return this;
   }
};

JString KeySpecFactory_DES;
JString KeySpecFactory_DESEDE;

void KeySpecFactory_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   KeySpecFactory_DES = JR_lit("DES");
   
   KeySpecFactory_DESEDE = JR_lit("DESede");
}

KeySpec KeySpecFactory_getInstance2(JString algorithm, char * keyData)
{
        return null;
}


