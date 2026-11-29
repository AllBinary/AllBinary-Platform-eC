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
// package org.allbinary.graphics.j2me.workarea.tools
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "PointsDomUtil"
import "LinesGraphicItem"
import "GraphicItemInterface"
import "Node"

public class GraphicItemBuilder : JObject
{
public:
   GraphicItemBuilder jinit_GraphicItemBuilder_0()
   {
      jinit_JObject_0();
      {
      }
      return this;
   }
};


void GraphicItemBuilder_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}

JObject GraphicItemBuilder_getInstance1(Node node)
{
      PointsDomUtil jtemp1;
        JString graphicItemName;
        graphicItemName = node.getNodeName();
        jtemp1 = PointsDomUtil_getInstance();
        if (graphicItemName.compareTo(jtemp1.LINES) == 0) {
            return (LinesGraphicItem { }).jinit_LinesGraphicItem_1(node);
        } else {
            JR_throw((Exception { }).jinit_Exception_1(JR_concat(JR_ofString(JR_lit("Graphic Item Does Not Exist: ")), JR_ofString(graphicItemName))));
        }
}


