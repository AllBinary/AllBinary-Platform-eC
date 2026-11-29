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
// package org.allbinary.logic.visual.dhtml.style.css.property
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
import "CssPropertyData"
import "CssPropertyValidationFactory"
import "ValidationInterface"
import "NodeList"
import "HashMap"

public class CssPropertiesValidationFactory : JObject
{
public:
   CssPropertiesValidationFactory jinit_CssPropertiesValidationFactory_0()
   {
      jinit_JObject_0();
      {
      }
      return this;
   }
};


void CssPropertiesValidationFactory_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}

BasicArrayList CssPropertiesValidationFactory_getInstance_1_NodeList(NodeList nodeList)
{
      CssPropertyData jtemp2;
        BasicArrayList propertiesVector;
        propertiesVector = (BasicArrayListD { }).jinit_BasicArrayListD_0();
        { int index; for (index = 0; index < nodeList.getLength(); index++) {
            Node node;
            node = nodeList.item(index);
            jtemp2 = CssPropertyData_getInstance();
            
            if (node.getNodeName().compareTo(jtemp2.NAME) == 0) {
                JObject cssPropertyValidationInterface;
                cssPropertyValidationInterface = ((JObject)(CssPropertyValidationFactory_getInstance1(node)));
                propertiesVector.add(cssPropertyValidationInterface);
            }
        } }
        return propertiesVector;
}

BasicArrayList CssPropertiesValidationFactory_getInstance_1_HashMap(HashMap hashMap)
{
        BasicArrayList styles;
        styles = (BasicArrayListD { }).jinit_BasicArrayListD_0();
        return styles;
}


