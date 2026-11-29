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
// package org.allbinary.logic.system.hardware.windows
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "HardwareInterface"
import "BasicArrayList"
import "ComponentFactory"
import "BasicArrayListD"
import "MediaInterface"
import "BridgeInterface"
import "CpuInterface"
import "EthernetInterface"
import "FireWireInterface"
import "HardDriveControllerInterface"
import "HardDriveInterface"
import "MachineAccessControlAddressInterface"
import "MonitorInterface"
import "UsbInterface"
import "VideoInterface"
import "HardwareComponentInterface"
import "StringMaker"
import "CommonSeps"
import "StdUtil"
import "ABHashtable"

public class WindowsHardware : JObject
{
public:
   BasicArrayList componentInterfaceVector;
   BasicArrayList videoInterfaceVector;
   BasicArrayList hardDriveControllerInterfaceVector;
   BasicArrayList cpuInterfaceVector;
   BasicArrayList usbInterfaceVector;
   BasicArrayList ethernetInterfaceVector;
   BasicArrayList multimediaInterfaceVector;
   BasicArrayList fireWireInterfaceVector;
   BasicArrayList bridgeInterfaceVector;
   BasicArrayList hardDriveInterfaceVector;
   BasicArrayList macInterfaceVector;
   BasicArrayList monitorInterfaceVector;
   JString NAME;
   int MINHARDWARE;
   ComponentFactory componentFactory;

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "HardwareInterface") || JObject::jimplements(jname);
   }

   void jfields_WindowsHardware()
   {
    this.NAME = JR_lit("Windows Hardware Profile");
    this.MINHARDWARE = 0;
    this.componentFactory = ComponentFactory_getInstance();
   }
   WindowsHardware jinit_WindowsHardware_0()
   {
      jinit_JObject_0();
      jfields_WindowsHardware();
      {
        {
            JR_Frame jtry1;
            Throwable jrethrow1 = null;
            JR_push(&jtry1);
            if (setjmp(jtry1.buf) == 0) {
            this.componentInterfaceVector = (BasicArrayListD { }).jinit_BasicArrayListD_0();
            this.videoInterfaceVector = (BasicArrayListD { }).jinit_BasicArrayListD_0();
            this.hardDriveControllerInterfaceVector = (BasicArrayListD { }).jinit_BasicArrayListD_0();
            this.cpuInterfaceVector = (BasicArrayListD { }).jinit_BasicArrayListD_0();
            this.usbInterfaceVector = (BasicArrayListD { }).jinit_BasicArrayListD_0();
            this.ethernetInterfaceVector = (BasicArrayListD { }).jinit_BasicArrayListD_0();
            this.multimediaInterfaceVector = (BasicArrayListD { }).jinit_BasicArrayListD_0();
            this.fireWireInterfaceVector = (BasicArrayListD { }).jinit_BasicArrayListD_0();
            this.bridgeInterfaceVector = (BasicArrayListD { }).jinit_BasicArrayListD_0();
            this.hardDriveInterfaceVector = (BasicArrayListD { }).jinit_BasicArrayListD_0();
            this.macInterfaceVector = (BasicArrayListD { }).jinit_BasicArrayListD_0();
            this.monitorInterfaceVector = (BasicArrayListD { }).jinit_BasicArrayListD_0();
            if (this.componentInterfaceVector.size() < this.MINHARDWARE) {
                JR_throw((Exception { }).jinit_Exception_1(JR_lit("Not Enough Data For A Valid License On Windows")));
            }
            JR_pop(&jtry1);
            } else {
            Throwable jcaught1 = jtry1.exception;
            if (JR_isA(jcaught1, class(Exception))) {
            Exception e = (Exception)jcaught1;
            JR_throw(e);
            }
            else jrethrow1 = jcaught1;
            }
            if (jrethrow1 != null) JR_throw(jrethrow1);
        }
      }
      return this;
   }
   JString getComponentType(JString component)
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
        } else {
            return null;
        }
   }
   virtual JObject getMultimedia(int index)
   {
        return ((JObject)(this.multimediaInterfaceVector.get_(index)));
   }
   virtual JObject getBridge(int index)
   {
        return ((JObject)(this.bridgeInterfaceVector.get_(index)));
   }
   virtual JObject getCpu(int index)
   {
        return ((JObject)(this.cpuInterfaceVector.get_(index)));
   }
   virtual JObject getEthernet(int index)
   {
        return ((JObject)(this.ethernetInterfaceVector.get_(index)));
   }
   virtual JObject getFireWire(int index)
   {
        return ((JObject)(this.fireWireInterfaceVector.get_(index)));
   }
   virtual JObject getHardDriveController(int index)
   {
        return ((JObject)(this.hardDriveControllerInterfaceVector.get_(index)));
   }
   virtual JObject getHardDrive(int index)
   {
        return ((JObject)(this.hardDriveInterfaceVector.get_(index)));
   }
   virtual JObject getMachineAccessControlAddress(int index)
   {
        return ((JObject)(this.macInterfaceVector.get_(index)));
   }
   virtual JObject getMonitor(int index)
   {
        return ((JObject)(this.monitorInterfaceVector.get_(index)));
   }
   virtual JObject getUsb(int index)
   {
        return ((JObject)(this.usbInterfaceVector.get_(index)));
   }
   virtual JObject getVideo(int index)
   {
        return ((JObject)(this.videoInterfaceVector.get_(index)));
   }
   virtual JObject getComponent(int index)
   {
        return ((JObject)(this.componentInterfaceVector.get_(index)));
   }
   virtual JString toString()
   {
      CommonSeps jtemp1;
        StringMaker hardwareBuffer;
        int size;
        hardwareBuffer = (StringMaker { }).jinit_StringMaker_0();
        size = this.componentInterfaceVector.size();
        { int index; for (index = 0; index < size; index++) {
            JObject componentInterface;
            componentInterface = ((JObject)(this.componentInterfaceVector.get_(index)));
            hardwareBuffer.append(((JString)((void * (*)(void *))JR_method(componentInterface, "toString"))(componentInterface)));
            jtemp1 = CommonSeps_getInstance();
            hardwareBuffer.append(jtemp1.NEW_LINE);
        } }
        return hardwareBuffer.toString();
   }
   virtual bool compareTo(JObject hardwareInterface)
   {
        return true;
   }
   virtual ABHashtable difference(JObject hardwareInterface)
   {
      StdUtil jtemp2;
        jtemp2 = StdUtil_getInstance();
        return jtemp2.NULL_TABLE;
   }
};


void WindowsHardware_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


