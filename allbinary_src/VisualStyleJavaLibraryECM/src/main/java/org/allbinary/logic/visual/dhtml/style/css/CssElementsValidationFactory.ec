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
// package org.allbinary.logic.visual.dhtml.style.css
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "BasicArrayListD"
import "BasicArrayList"
import "Node"
import "ValidationInterface"
import "CssElementValidationFactory"
import "HashMap"

public class CssElementsValidationFactory : JObject
{
public:
   CssElementsValidationFactory jinit_CssElementsValidationFactory_0()
   {
      jinit_JObject_0();
      {
      }
      return this;
   }
};


void CssElementsValidationFactory_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}

BasicArrayList CssElementsValidationFactory_getInstance_1_BasicArrayList(BasicArrayList cssElementStyleNodeList)
{
        BasicArrayList styles;
        int size;
        Node cssElementStyleNode;
        JObject cssValidationInterface;
        styles = (BasicArrayListD { }).jinit_BasicArrayListD_0();
        size = cssElementStyleNodeList.size();
        cssElementStyleNode = null;
        cssValidationInterface = null;
        { int index; for (index = 0; index < size; index++) {
            cssElementStyleNode = ((Node)(cssElementStyleNodeList.get_(index)));
            cssValidationInterface = ((JObject)(CssElementValidationFactory_getInstance1(cssElementStyleNode)));
            styles.add(cssValidationInterface);
        } }
        return styles;
}

BasicArrayList CssElementsValidationFactory_getInstance_1_HashMap(HashMap hashMap)
{
        BasicArrayList styles;
        styles = (BasicArrayListD { }).jinit_BasicArrayListD_0();
        return styles;
}


