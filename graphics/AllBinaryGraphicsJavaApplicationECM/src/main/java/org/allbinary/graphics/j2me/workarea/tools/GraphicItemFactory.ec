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
import "HashMap"
import "SelectionToolFactory"
import "GraphicsItemInterfaceFactoryInterface"
import "StdUtil"
import "LinesGraphicItem"
import "LinesGraphicItemFactory"
import "LOGGING"
import "GraphicItemBuilder"
import "Node"
import "GraphicItemInterface"
import "BasicArrayList"

public class GraphicItemFactory : JObject
{
public:
   HashMap graphicItems;
   JObject DEFAULT;

   void jfields_GraphicItemFactory()
   {
    this.DEFAULT = (SelectionToolFactory { }).jinit_SelectionToolFactory_0();
   }
   GraphicItemFactory jinit_GraphicItemFactory_0()
   {
      StdUtil jtemp1;
      jinit_JObject_0();
      jfields_GraphicItemFactory();
      {
        jtemp1 = StdUtil_getInstance();
        this.graphicItems = jtemp1.createHashMap();
        this.graphicItems.put(LinesGraphicItem_getStaticName(), (LinesGraphicItemFactory { }).jinit_LinesGraphicItemFactory_0());
      }
      return this;
   }
   virtual JObject getInstance_1_String(JString itemName)
   {
        JObject graphicsItemInterfaceFactoryInterface;
        graphicsItemInterfaceFactoryInterface = ((JObject)(this.graphicItems.get_(itemName)));
        if (graphicsItemInterfaceFactoryInterface == null) {
            graphicsItemInterfaceFactoryInterface = this.DEFAULT;
        }
        return graphicsItemInterfaceFactoryInterface;
   }
   virtual HashMap getInstance_1_BasicArrayList(BasicArrayList graphicItemNodeList)
   {
      StdUtil jtemp2;
        int numberOfItems;
        HashMap graphicItemHashMap;
        numberOfItems = graphicItemNodeList.size();
        jtemp2 = StdUtil_getInstance();
        graphicItemHashMap = jtemp2.createHashMap();
        if (LOGGING_contains((LOGGING_jclinit(), LOGGING_MENUEVENT))) {
        }
        { int index; for (index = 0; index < numberOfItems; index++) {
            JObject graphicItem;
            graphicItem = GraphicItemBuilder_getInstance1(((Node)(graphicItemNodeList.get_(index))));
            graphicItemHashMap.put(((MutableTreeNode)((void * (*)(void *))JR_method(graphicItem, "getTreeNode"))(graphicItem)), graphicItem);
        } }
        return graphicItemHashMap;
   }
};

GraphicItemFactory GraphicItemFactory_instance;

void GraphicItemFactory_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   GraphicItemFactory_instance = (GraphicItemFactory { }).jinit_GraphicItemFactory_0();
}

GraphicItemFactory GraphicItemFactory_getInstance()
{
        return (GraphicItemFactory_jclinit(), GraphicItemFactory_instance);
}


