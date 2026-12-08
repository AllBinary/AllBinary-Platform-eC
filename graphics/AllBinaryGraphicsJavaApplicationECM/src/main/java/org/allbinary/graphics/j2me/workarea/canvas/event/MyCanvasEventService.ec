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
// package org.allbinary.graphics.j2me.workarea.canvas.event
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "EventListenerList"
import "EventListener"
import "MyCanvasEventListener"
import "MyCanvasEvent"

public class MyCanvasEventService : JObject
{
public:
   MyCanvasEventService jinit_MyCanvasEventService_0()
   {
      jinit_JObject_0();
      {
      }
      return this;
   }
};

EventListenerList MyCanvasEventService_listenerList;
JString MyCanvasEventService_DELETE;
JString MyCanvasEventService_DUPLICATE;
JString MyCanvasEventService_SELECT;
JString MyCanvasEventService_ROTATE;
JString MyCanvasEventService_EXPLODE;
JString MyCanvasEventService_AUTOEXPLODE;
JString MyCanvasEventService_CENTER;

void MyCanvasEventService_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   MyCanvasEventService_listenerList = (EventListenerList { }).jinit_EventListenerList_0();
   
   MyCanvasEventService_DELETE = JR_lit("delete");
   
   MyCanvasEventService_DUPLICATE = JR_lit("duplicate");
   
   MyCanvasEventService_SELECT = JR_lit("select");
   
   MyCanvasEventService_ROTATE = JR_lit("rotate");
   
   MyCanvasEventService_EXPLODE = JR_lit("explode");
   
   MyCanvasEventService_AUTOEXPLODE = JR_lit("autoExplode");
   
   MyCanvasEventService_CENTER = JR_lit("center");
}

// synchronized
void MyCanvasEventService_addListener(JObject listener)
{
        (MyCanvasEventService_jclinit(), MyCanvasEventService_listenerList).add(((JClass)(((JClass)(JR_getClass(listener))))), ((JObject)(listener)));
}

// synchronized
void MyCanvasEventService_removeListener(JObject listener)
{
        (MyCanvasEventService_jclinit(), MyCanvasEventService_listenerList).remove(((JClass)(((JClass)(JR_getClass(listener))))), ((JObject)(listener)));
}

// synchronized
void MyCanvasEventService_fire(MyCanvasEvent evt)
{
      JObject jtemp1;
      JString jtemp2;
      JString jtemp3;
      JString jtemp4;
      JString jtemp5;
      JString jtemp6;
      JString jtemp7;
      JString jtemp8;
        JObject * listeners;
        listeners = (MyCanvasEventService_jclinit(), MyCanvasEventService_listenerList).getListenerList();
        { int i; for (i = 0; i < JR_len(listeners); i += 2) {
            jtemp1 = listeners[i + 1];
            if (listeners[i] == JR_getClass(jtemp1)) {
                jtemp2 = evt.getCommand();
                if (jtemp2.compareTo((MyCanvasEventService_jclinit(), MyCanvasEventService_DELETE)) == 0) {
                    ((void (*)(void *, void *))JR_method((((JObject)(listeners[i + 1]))), "delete_"))((((JObject)(listeners[i + 1]))), evt);
                } else if (jtemp3.compareTo((MyCanvasEventService_jclinit(), MyCanvasEventService_DUPLICATE)) == 0) {
                    ((void (*)(void *, void *))JR_method((((JObject)(listeners[i + 1]))), "duplicate"))((((JObject)(listeners[i + 1]))), evt);
                } else if (jtemp4.compareTo((MyCanvasEventService_jclinit(), MyCanvasEventService_SELECT)) == 0) {
                    ((void (*)(void *, void *))JR_method((((JObject)(listeners[i + 1]))), "select"))((((JObject)(listeners[i + 1]))), evt);
                } else if (jtemp5.compareTo((MyCanvasEventService_jclinit(), MyCanvasEventService_ROTATE)) == 0) {
                    ((void (*)(void *, void *))JR_method((((JObject)(listeners[i + 1]))), "rotate"))((((JObject)(listeners[i + 1]))), evt);
                } else if (jtemp6.compareTo((MyCanvasEventService_jclinit(), MyCanvasEventService_EXPLODE)) == 0) {
                    ((void (*)(void *, void *))JR_method((((JObject)(listeners[i + 1]))), "explode"))((((JObject)(listeners[i + 1]))), evt);
                } else if (jtemp7.compareTo((MyCanvasEventService_jclinit(), MyCanvasEventService_AUTOEXPLODE)) == 0) {
                    ((void (*)(void *, void *))JR_method((((JObject)(listeners[i + 1]))), "autoExplode"))((((JObject)(listeners[i + 1]))), evt);
                } else if (jtemp8.compareTo((MyCanvasEventService_jclinit(), MyCanvasEventService_CENTER)) == 0) {
                    ((void (*)(void *, void *))JR_method((((JObject)(listeners[i + 1]))), "center"))((((JObject)(listeners[i + 1]))), evt);
                }
            }
        } }
}


