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
// package tags
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "TagSupport"
import "CommonStrings"
import "TagStrings"

public class CustomTagSupport : TagSupport
{
public:
   CommonStrings commonStrings;
   TagStrings tagStrings;

   void jfields_CustomTagSupport()
   {
    this.commonStrings = CommonStrings_getInstance();
    this.tagStrings = TagStrings_getInstance();
   }

   CustomTagSupport jinit_CustomTagSupport_0()
   {
      jinit_TagSupport_0();
      jfields_CustomTagSupport();
      return this;
   }
};


void CustomTagSupport_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


