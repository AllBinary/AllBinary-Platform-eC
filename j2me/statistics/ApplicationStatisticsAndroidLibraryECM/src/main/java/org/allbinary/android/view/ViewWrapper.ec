/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2025 AllBinary 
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
// package org.allbinary.android.view
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "BaseViewWrapper"
import "View"

public class ViewWrapper : BaseViewWrapper
{
public:
   View view;
   ViewWrapper jinit_ViewWrapper_1(View view)
   {
      jinit_BaseViewWrapper_0();
      {
        this.view = view;
      }
      return this;
   }
   virtual void invalidate()
   {
        this.view.invalidate();
   }
   virtual void postInvalidate()
   {
        this.view.postInvalidate();
   }
};


void ViewWrapper_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


