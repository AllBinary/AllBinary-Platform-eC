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
// package org.allbinary.graphics.form
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "Features"
import "TouchFeatureFactory"
import "ScrollSelectionFormNoneFactory"
import "CommandCurrentSelectionForm"
import "ScrollSelectionForm"
import "ABCustomItem"
import "Rectangle"
import "FormType"
import "BasicColor"

public class CommandCurrentSelectionFormFactory : JObject
{
public:

   CommandCurrentSelectionFormFactory jinit_CommandCurrentSelectionFormFactory_0()
   {
      jinit_JObject_0();
      return this;
   }
};


void CommandCurrentSelectionFormFactory_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}

ScrollSelectionForm CommandCurrentSelectionFormFactory_getInstance8(JString title, ABCustomItem * items, Rectangle rectangle, FormType formType, int border, bool moveForSmallScreen, BasicColor backgroundBasicColor, BasicColor foregroundBasicColor)
{
      Features jtemp1;
      TouchFeatureFactory jtemp2;
        jtemp2 = TouchFeatureFactory_getInstance();
        jtemp1 = Features_getInstance();
        if (jtemp1.isFeature(jtemp2.TOUCH_ENABLED)) {
            ScrollSelectionForm scrollSelectionForm;
            scrollSelectionForm = (CommandCurrentSelectionForm { }).jinit_CommandCurrentSelectionForm_6(title, (void *)(items), border, moveForSmallScreen, backgroundBasicColor, foregroundBasicColor);
            scrollSelectionForm.init(rectangle, formType);
            return scrollSelectionForm;
        } else {
            return ScrollSelectionFormNoneFactory_getInstance();
        }
}


