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
// package org.allbinary.logic.system.hardware.linux
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "LogUtil"
import "ComponentFactory"
import "PCI"
import "HardwareComponentInterface"
import "Video"
import "Usb"
import "HardDriveController"
import "Media"
import "Bridge"
import "Ethernet"
import "Unknown"
import "CommonStrings"
import "LogConfigTypes"
import "LogConfigTypeFactory"

public class PCComponentFactory : JObject
{
public:
   LogUtil logUtil;
   ComponentFactory componentFactory;

   void jfields_PCComponentFactory()
   {
    this.logUtil = LogUtil_getInstance();
    this.componentFactory = ComponentFactory_getInstance();
   }
   PCComponentFactory jinit_PCComponentFactory_0()
   {
      jinit_JObject_0();
      jfields_PCComponentFactory();
      {
      }
      return this;
   }
   virtual JObject getInstance2(JString component, JString componentData)
   {
      LogConfigTypeFactory jtemp1;
        {
            JR_Frame jtry1;
            Throwable jrethrow1 = null;
            JR_push(&jtry1);
            if (setjmp(jtry1.buf) == 0) {
            if (component != null) {
                if (component.compareTo(this.componentFactory.ETHERNET.toString()) == 0) {
                    { JObject jreturnValue = ((JObject)((Ethernet { }).jinit_Ethernet_1(componentData))); JR_pop(&jtry1); return jreturnValue; }
                } else if (component.compareTo(this.componentFactory.BRIDGE.toString()) == 0) {
                    { JObject jreturnValue = ((JObject)((Bridge { }).jinit_Bridge_1(componentData))); JR_pop(&jtry1); return jreturnValue; }
                } else if (component.compareTo(this.componentFactory.IDE.toString()) == 0) {
                    { JObject jreturnValue = ((JObject)((HardDriveController { }).jinit_HardDriveController_1(componentData))); JR_pop(&jtry1); return jreturnValue; }
                } else if (component.compareTo(this.componentFactory.MULTIMEDIA.toString()) == 0) {
                    { JObject jreturnValue = ((JObject)((Media { }).jinit_Media_1(componentData))); JR_pop(&jtry1); return jreturnValue; }
                } else if (component.compareTo(this.componentFactory.SCSI.toString()) == 0) {
                    { JObject jreturnValue = ((JObject)((HardDriveController { }).jinit_HardDriveController_1(componentData))); JR_pop(&jtry1); return jreturnValue; }
                } else if (component.compareTo(this.componentFactory.USB.toString()) == 0) {
                    { JObject jreturnValue = ((JObject)((Usb { }).jinit_Usb_1(componentData))); JR_pop(&jtry1); return jreturnValue; }
                } else if (component.compareTo(this.componentFactory.VGA.toString()) == 0) {
                    { JObject jreturnValue = ((JObject)((Video { }).jinit_Video_1(componentData))); JR_pop(&jtry1); return jreturnValue; }
                } else if (component.compareTo(this.componentFactory.PCI.toString()) == 0) {
                    { JObject jreturnValue = ((JObject)((PCI { }).jinit_PCI_1(componentData))); JR_pop(&jtry1); return jreturnValue; }
                }
            }
            { JObject jreturnValue = ((JObject)((Unknown { }).jinit_Unknown_1(componentData))); JR_pop(&jtry1); return jreturnValue; }
            JR_pop(&jtry1);
            } else {
            Throwable jcaught1 = jtry1.exception;
            if (JR_isA(jcaught1, class(Exception))) {
            Exception e = (Exception)jcaught1;
            CommonStrings commonStrings;
            commonStrings = CommonStrings_getInstance();
            jtemp1 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp1.FACTORYERROR)) {
                this.logUtil.put(commonStrings.EXCEPTION, this, commonStrings.GET_INSTANCE, e);
            }
            return (Unknown { }).jinit_Unknown_1(commonStrings.EXCEPTION);
            }
            else jrethrow1 = jcaught1;
            }
            if (jrethrow1 != null) JR_throw(jrethrow1);
        }
   }
   virtual JString getComponentType(JString component)
   {
        if (component.indexOf_1(this.componentFactory.ETHERNET.toString()) >= 0) {
            return this.componentFactory.ETHERNET.toString();
        } else if (component.indexOf_1(this.componentFactory.BRIDGE.toString()) >= 0) {
            return this.componentFactory.BRIDGE.toString();
        } else if (component.indexOf_1(this.componentFactory.IDE.toString()) >= 0) {
            return this.componentFactory.IDE.toString();
        } else if (component.indexOf_1(this.componentFactory.MULTIMEDIA.toString()) >= 0) {
            return this.componentFactory.MULTIMEDIA.toString();
        } else if (component.indexOf_1(this.componentFactory.SCSI.toString()) >= 0) {
            return this.componentFactory.SCSI.toString();
        } else if (component.indexOf_1(this.componentFactory.USB.toString()) >= 0) {
            return this.componentFactory.USB.toString();
        } else if (component.indexOf_1(this.componentFactory.VGA.toString()) >= 0) {
            return this.componentFactory.VGA.toString();
        } else if (component.compareTo(this.componentFactory.PCI.toString()) == 0) {
            return this.componentFactory.PCI.toString();
        }
        return this.componentFactory.UNKNOWN.toString();
   }
};

PCComponentFactory PCComponentFactory_instance;

void PCComponentFactory_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   PCComponentFactory_instance = (PCComponentFactory { }).jinit_PCComponentFactory_0();
}

PCComponentFactory PCComponentFactory_getInstance()
{
        return (PCComponentFactory_jclinit(), PCComponentFactory_instance);
}


