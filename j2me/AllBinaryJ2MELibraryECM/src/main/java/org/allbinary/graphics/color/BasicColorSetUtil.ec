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
// package org.allbinary.graphics.color
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "Graphics"
import "BasicColor"

public class BasicColorSetUtil : JObject
{
public:
   BasicColorSetUtil jinit_BasicColorSetUtil_0()
   {
      jinit_JObject_0();
      {
      }
      return this;
   }
   virtual void setBasicColorP(Graphics graphics, BasicColor basicColor)
   {
        graphics.setColor_1_int(basicColor.intValue());
   }
   virtual void setBasicColorP3(Graphics graphics, BasicColor basicColor, int value)
   {
        graphics.setColor_1_int(value);
   }
};

BasicColorSetUtil BasicColorSetUtil_instance;

void BasicColorSetUtil_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   BasicColorSetUtil_instance = (BasicColorSetUtil { }).jinit_BasicColorSetUtil_0();
}

BasicColorSetUtil BasicColorSetUtil_getInstance()
{
        return (BasicColorSetUtil_jclinit(), BasicColorSetUtil_instance);
}


