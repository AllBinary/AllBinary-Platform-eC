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
// package org.allbinary.business.category
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "StringUtils"
import "AbPathData"
import "AbPath"
import "NamedNodeMap"
import "CategoryData"
import "Attr"
import "DomSearchHelper"
import "Node"
import "DomNodeHelper"
import "StringUtil"

public class CategoryUtil : JObject
{
public:
   CategoryUtil jinit_CategoryUtil_0()
   {
      jinit_JObject_0();
      {
      }
      return this;
   }
};


void CategoryUtil_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}

// synchronized
int CategoryUtil_getPathLevel(AbPath categoryPath)
{
      AbPathData jtemp1;
        int count;
        jtemp1 = AbPathData_getInstance();
        count = StringUtils_countMatches(categoryPath.toString(), jtemp1.SEPARATOR);
        return count;
}

// synchronized
JString CategoryUtil_getNameFromNode(Node node)
{
      CategoryData jtemp2;
      CategoryData jtemp3;
      StringUtil jtemp4;
        NamedNodeMap attributes;
        Attr attrNode;
        attributes = node.getAttributes();
        jtemp2 = CategoryData_getInstance();
        attrNode = ((Attr)(attributes.getNamedItem(jtemp2.LABEL)));
        if (attrNode != null) {
            return attrNode.getValue();
        } else {
            Node labelNode;
            jtemp3 = CategoryData_getInstance();
            labelNode = DomSearchHelper_getNodeNoThrow(jtemp3.LABEL, node.getChildNodes());
            if (labelNode != null) {
                return DomNodeHelper_getTextNodeValue_1(labelNode);
            }
        }
        jtemp4 = StringUtil_getInstance();
        return jtemp4.EMPTY_STRING;
}


