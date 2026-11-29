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
// package org.allbinary.animation.caption
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "Animation"
import "BasicColor"
import "Graphics"

public class CaptionAnimationHelperBase : Animation
{
public:

   CaptionAnimationHelperBase jinit_CaptionAnimationHelperBase_0()
   {
      jinit_Animation_0();
      return this;
   }
   virtual bool isShowing()
   {
        return false;
   }
   virtual void tick()
   {
   }
   virtual void update(JString message, BasicColor basicColor)
   {
   }
   virtual void paintXY(Graphics graphics, int x, int y)
   {
   }
};

CaptionAnimationHelperBase CaptionAnimationHelperBase_INSTANCE;

void CaptionAnimationHelperBase_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   CaptionAnimationHelperBase_INSTANCE = (CaptionAnimationHelperBase { }).jinit_CaptionAnimationHelperBase_0();
}


