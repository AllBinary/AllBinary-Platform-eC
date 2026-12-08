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
// package org.allbinary.graphics.j2me.workarea.tools.event
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "EventListenerList"
import "EventListener"
import "MyGraphicItemEventListener"
import "MyGraphicItemEvent"

public class MyGraphicItemEventService : JObject
{
public:
   MyGraphicItemEventService jinit_MyGraphicItemEventService_0()
   {
      jinit_JObject_0();
      {
      }
      return this;
   }
};

EventListenerList MyGraphicItemEventService_listenerList;
JString MyGraphicItemEventService_DELETE;
JString MyGraphicItemEventService_DESELECT;
JString MyGraphicItemEventService_SELECT;
JString MyGraphicItemEventService_DUPLICATE;
JString MyGraphicItemEventService_ROTATE;

void MyGraphicItemEventService_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   MyGraphicItemEventService_listenerList = (EventListenerList { }).jinit_EventListenerList_0();
   
   MyGraphicItemEventService_DELETE = JR_lit("delete");
   
   MyGraphicItemEventService_DESELECT = JR_lit("deselect");
   
   MyGraphicItemEventService_SELECT = JR_lit("select");
   
   MyGraphicItemEventService_DUPLICATE = JR_lit("duplicate");
   
   MyGraphicItemEventService_ROTATE = JR_lit("rotate");
}

// synchronized
void MyGraphicItemEventService_addListener(JObject listener)
{
        (MyGraphicItemEventService_jclinit(), MyGraphicItemEventService_listenerList).add(((JClass)(((JClass)(JR_getClass(listener))))), ((JObject)(listener)));
}

// synchronized
void MyGraphicItemEventService_removeListener(JObject listener)
{
        (MyGraphicItemEventService_jclinit(), MyGraphicItemEventService_listenerList).remove(((JClass)(((JClass)(JR_getClass(listener))))), ((JObject)(listener)));
}

// synchronized
void MyGraphicItemEventService_fire(MyGraphicItemEvent evt)
{
      JObject jtemp1;
      JString jtemp2;
      JString jtemp3;
      JString jtemp4;
      JString jtemp5;
      JString jtemp6;
        JObject * listeners;
        listeners = (MyGraphicItemEventService_jclinit(), MyGraphicItemEventService_listenerList).getListenerList();
        { int i; for (i = 0; i < JR_len(listeners); i += 2) {
            jtemp1 = listeners[i + 1];
            if (listeners[i] == JR_getClass(jtemp1)) {
                jtemp2 = evt.getCommand();
                if (jtemp2.compareTo((MyGraphicItemEventService_jclinit(), MyGraphicItemEventService_SELECT)) == 0) {
                    ((void (*)(void *, void *))JR_method((((JObject)(listeners[i + 1]))), "highlight"))((((JObject)(listeners[i + 1]))), evt);
                } else if (jtemp3.compareTo((MyGraphicItemEventService_jclinit(), MyGraphicItemEventService_DESELECT)) == 0) {
                    ((void (*)(void *, void *))JR_method((((JObject)(listeners[i + 1]))), "deselect"))((((JObject)(listeners[i + 1]))), evt);
                } else if (jtemp4.compareTo((MyGraphicItemEventService_jclinit(), MyGraphicItemEventService_DELETE)) == 0) {
                    ((void (*)(void *, void *))JR_method((((JObject)(listeners[i + 1]))), "delete_"))((((JObject)(listeners[i + 1]))), evt);
                } else if (jtemp5.compareTo((MyGraphicItemEventService_jclinit(), MyGraphicItemEventService_DUPLICATE)) == 0) {
                    ((void (*)(void *, void *))JR_method((((JObject)(listeners[i + 1]))), "duplicate"))((((JObject)(listeners[i + 1]))), evt);
                } else if (jtemp6.compareTo((MyGraphicItemEventService_jclinit(), MyGraphicItemEventService_ROTATE)) == 0) {
                    ((void (*)(void *, void *))JR_method((((JObject)(listeners[i + 1]))), "rotate"))((((JObject)(listeners[i + 1]))), evt);
                }
            }
        } }
}


