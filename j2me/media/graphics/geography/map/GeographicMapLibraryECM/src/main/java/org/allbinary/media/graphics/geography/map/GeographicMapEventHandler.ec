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
// package org.allbinary.media.graphics.geography.map
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "BasicEventHandler"
import "BasicArrayListD"
import "BasicArrayList"
import "AllBinaryGameLayer"
import "EventListenerInterface"
import "EventStrings"

public class GeographicMapEventHandler : BasicEventHandler
{
public:
   BasicArrayList list;

   void jfields_GeographicMapEventHandler()
   {
    this.list = (BasicArrayListD { }).jinit_BasicArrayListD_0();
   }
   GeographicMapEventHandler jinit_GeographicMapEventHandler_0()
   {
      jinit_BasicEventHandler_0();
      jfields_GeographicMapEventHandler();
      {
      }
      return this;
   }
   virtual void addListener(AllBinaryGameLayer gameLayer)
   {
        if (!this.list.contains(gameLayer)) {
            this.list.add(gameLayer);
        }
   }
   virtual void removeAllListeners()
   {
        this.list.clear();
        BasicEventHandler::removeAllListeners();
   }
   virtual void removeListener(JObject eventListenerInterface)
   {
        this.list.remove(eventListenerInterface);
        BasicEventHandler::removeListener(eventListenerInterface);
   }
   virtual void fireEvent()
   {
      EventStrings jtemp1;
      int jtemp2;
        index--; jtemp2 = index;
        { int index; for (index = this.list.size(); jtemp2 >= 0; ) {
            {
                JR_Frame jtry1;
                Throwable jrethrow1 = null;
                JR_push(&jtry1);
                if (setjmp(jtry1.buf) == 0) {
                AllBinaryGameLayer gameLayer;
                gameLayer = ((AllBinaryGameLayer)(this.list.get_(index)));
                gameLayer.move();
                JR_pop(&jtry1);
                } else {
                Throwable jcaught1 = jtry1.exception;
                if (JR_isA(jcaught1, class(Exception))) {
                Exception e = (Exception)jcaught1;
                jtemp1 = EventStrings_getInstance();
                this.logUtil.put(this.commonStrings.EXCEPTION, this, jtemp1.FIRE_EVENT, e);
                }
                else jrethrow1 = jcaught1;
                }
                if (jrethrow1 != null) JR_throw(jrethrow1);
            }
        } }
   }
};

GeographicMapEventHandler GeographicMapEventHandler_instance;

void GeographicMapEventHandler_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   GeographicMapEventHandler_instance = (GeographicMapEventHandler { }).jinit_GeographicMapEventHandler_0();
}

GeographicMapEventHandler GeographicMapEventHandler_getInstance()
{
        return (GeographicMapEventHandler_jclinit(), GeographicMapEventHandler_instance);
}


