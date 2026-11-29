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
// package org.allbinary.layer
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "Layer"
import "Graphics"

public class NullLayer : Layer
{
public:
   NullLayer jinit_NullLayer_0()
   {
      {
        jinit_Layer_2(0, 0);
      }
      return this;
   }
   virtual void paint(Graphics graphics)
   {
   }
};

NullLayer NullLayer_instance;

void NullLayer_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   NullLayer_instance = (NullLayer { }).jinit_NullLayer_0();
}

NullLayer NullLayer_getInstance()
{
        return (NullLayer_jclinit(), NullLayer_instance);
}


