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
// package org.allbinary.graphics.j2me.workarea
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "BasicArrayList"
import "NodeList"
import "DomHelper"
import "Node"
import "Document"

public class WorkAreaDom : JObject
{
public:
   JString name;
   BasicArrayList canvasNodeList;
   WorkAreaDom jinit_WorkAreaDom_1(Document document)
   {
      DomHelper jtemp1;
      DomHelper jtemp3;
      jinit_JObject_0();
      {
        NodeList workAreaNodeList;
        workAreaNodeList = document.getElementsByTagName((WorkAreaDom_jclinit(), WorkAreaDom_WORKAREA));
        if (workAreaNodeList != null) {
            int numberOfworkAreas;
            numberOfworkAreas = workAreaNodeList.getLength();
            if (numberOfworkAreas == 1) {
                int numberOfNodes;
                Node nameNode;
                Node nameTextNode;
                numberOfNodes = workAreaNodeList.getLength();
                
                jtemp1 = DomHelper_getInstance();
                nameNode = jtemp1.searchNodeList_2_StringNodeList((WorkAreaDom_jclinit(), WorkAreaDom_NAME), workAreaNodeList.item(0).getChildNodes());
                nameTextNode = nameNode.getFirstChild();
                this.name = nameTextNode.getNodeValue();
            } else {
                JR_throw((Exception { }).jinit_Exception_1(JR_concat(JR_ofString(JR_lit("Wrong Number of WorkAreas: ")), JR_ofInt(numberOfworkAreas))));
            }
            
            jtemp3 = DomHelper_getInstance();
            this.canvasNodeList = jtemp3.getChildrenWithoutTextNodes((WorkAreaDom_jclinit(), WorkAreaDom_FRAMES), workAreaNodeList.item(0).getChildNodes());
        } else {
            JR_throw((Exception { }).jinit_Exception_1(JR_lit("workArea Node Not Found")));
        }
      }
      return this;
   }
   virtual JString getName()
   {
        return this.name;
   }
   virtual BasicArrayList getCanvasNodes()
   {
        return this.canvasNodeList;
   }
};

JString WorkAreaDom_WORKAREA;
JString WorkAreaDom_NAME;
JString WorkAreaDom_FRAMES;

void WorkAreaDom_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   WorkAreaDom_WORKAREA = JR_lit("workArea");
   
   WorkAreaDom_NAME = JR_lit("name");
   
   WorkAreaDom_FRAMES = JR_lit("frames");
}


