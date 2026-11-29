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
import "HardwareInterface"
import "LogUtil"
import "CommonStrings"
import "BasicArrayList"
import "Cpu"
import "LogConfigTypes"
import "LogConfigTypeFactory"
import "LineNumberReader"
import "BasicArrayListD"
import "FileReader"
import "SubDirectory"
import "AbFile"
import "FilePathData"
import "StringMaker"
import "CommonSeps"
import "PCComponentFactory"
import "HardwareComponentInterface"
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
import "StdUtil"
import "ABHashtable"

public class LinuxHardware : JObject
{
public:
   LogUtil logUtil;
   CommonStrings commonStrings;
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

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "HardwareInterface") || JObject::jimplements(jname);
   }

   void jfields_LinuxHardware()
   {
    this.logUtil = LogUtil_getInstance();
    this.commonStrings = CommonStrings_getInstance();
    this.NAME = JR_lit("Linux Hardware Profile");
    this.MINHARDWARE = 5;
   }
   LinuxHardware jinit_LinuxHardware_1(JString path)
   {
      jinit_JObject_0();
      jfields_LinuxHardware();
      {
        this.init_1(path);
      }
      return this;
   }
   LinuxHardware jinit_LinuxHardware_0()
   {
      LogConfigTypeFactory jtemp1;
      jinit_JObject_0();
      jfields_LinuxHardware();
      {
        Cpu cpu;
        this.init_1((LinuxHardware_jclinit(), LinuxHardware_PCIFILE));
        if (this.componentInterfaceVector.size() < this.MINHARDWARE) {
            JR_throw((Exception { }).jinit_Exception_1(JR_lit("Not Enough Data For A Valid License On Linux")));
        }
        cpu = (Cpu { }).jinit_Cpu_0();
        if (cpu != null) {
            this.cpuInterfaceVector.add(cpu);
            this.componentInterfaceVector.add(cpu);
        }
        jtemp1 = LogConfigTypeFactory_getInstance();
        if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp1.OS)) {
            this.logUtil.putF(JR_concat(JR_ofString(JR_lit("Hardware Data: ")), JR_ofString(this.toString())), this, this.commonStrings.CONSTRUCTOR);
        }
      }
      return this;
   }
   void init_1(JString filePath)
   {
      LogConfigTypeFactory jtemp2;
        LineNumberReader lineNumberReader;
        lineNumberReader = null;
        {
            JR_Frame jtry1;
            Throwable jrethrow1 = null;
            JR_push(&jtry1);
            if (setjmp(jtry1.buf) == 0) {
            this.init_2(lineNumberReader, filePath);
            JR_pop(&jtry1);
            } else {
            Throwable jcaught1 = jtry1.exception;
            if (JR_isA(jcaught1, class(Exception))) {
            Exception e = (Exception)jcaught1;
            jtemp2 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp2.OS)) {
                this.logUtil.put(JR_concat(JR_ofString(JR_lit("Hardware Data: ")), JR_ofString(this.toString())), this, this.commonStrings.CONSTRUCTOR, e);
            }
            JR_throw(e);
            }
            else jrethrow1 = jcaught1;
            }
            if (jrethrow1 != null) JR_throw(jrethrow1);
        }
   }
   void init_2(LineNumberReader lineNumberReader, JString filePath)
   {
      SubDirectory jtemp3;
      FilePathData jtemp4;
      LogConfigTypeFactory jtemp5;
      LogConfigTypeFactory jtemp6;
      LogConfigTypeFactory jtemp7;
      CommonSeps jtemp8;
      PCComponentFactory jtemp9;
      CommonSeps jtemp10;
      PCComponentFactory jtemp11;
        {
            JR_Frame jtry2;
            Throwable jrethrow2 = null;
            JR_push(&jtry2);
            if (setjmp(jtry2.buf) == 0) {
            FileReader pciFile;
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
            pciFile = (FileReader { }).jinit_FileReader_1(filePath);
            lineNumberReader = (LineNumberReader { }).jinit_LineNumberReader_1(pciFile);
            if (lineNumberReader == null) {
                BasicArrayList fileVector;
                jtemp4 = FilePathData_getInstance();
                jtemp3 = SubDirectory_getInstance();
                fileVector = jtemp3.search_2_StringAbFile(filePath, AbFile_createAbFile(jtemp4.PATH_START));
                if (!fileVector.isEmpty()) {
                    AbFile file;
                    file = ((AbFile)(fileVector.get_(0)));
                    lineNumberReader = (LineNumberReader { }).jinit_LineNumberReader_1((FileReader { }).jinit_FileReader_1(file.getPath()));
                }
                if (lineNumberReader == null) {
                    JR_throw((Exception { }).jinit_Exception_1(JR_lit("No Linux File Data")));
                }
            }
            if (lineNumberReader != null) {
                JString nextLine;
                jtemp6 = LogConfigTypeFactory_getInstance();
                if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp6.OS)) {
                    this.logUtil.putF(JR_lit("PCI File Found"), this, this.commonStrings.CONSTRUCTOR);
                }
                nextLine = lineNumberReader.readLine();
                while (nextLine != null) {
                    if (this.isNextHardware(nextLine)) {
                        break;
                    }
                    nextLine = lineNumberReader.readLine();
                }
                while (this.isNextHardware(nextLine)) {
                    StringMaker componentData;
                    JString componentType;
                    JObject componentInterface;
                    componentData = (StringMaker { }).jinit_StringMaker_0();
                    jtemp7 = LogConfigTypeFactory_getInstance();
                    if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp7.OS)) {
                        this.logUtil.putF(JR_concat(JR_ofString(JR_lit("Found Hardware Device: ")), JR_ofInt(this.componentInterfaceVector.size())), this, this.commonStrings.CONSTRUCTOR);
                    }
                    componentData.append(nextLine);
                    jtemp8 = CommonSeps_getInstance();
                    componentData.append(jtemp8.NEW_LINE);
                    nextLine = lineNumberReader.readLine();
                    jtemp9 = PCComponentFactory_getInstance();
                    componentType = jtemp9.getComponentType(nextLine);
                    while (true) {
                        componentData.append(nextLine);
                        jtemp10 = CommonSeps_getInstance();
                        componentData.append(jtemp10.NEW_LINE);
                        nextLine = lineNumberReader.readLine();
                        if (nextLine == null || this.isNextHardware(nextLine)) {
                            break;
                        }
                    }
                    jtemp11 = PCComponentFactory_getInstance();
                    componentInterface = jtemp11.getInstance2(componentType, componentData.toString());
                    if (componentInterface != null) {
                        this.componentInterfaceVector.add(componentInterface);
                    }
                }
            } else {
                jtemp5 = LogConfigTypeFactory_getInstance();
                if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp5.OS)) {
                    this.logUtil.putF(JR_lit("Could not load PCI File"), this, this.commonStrings.CONSTRUCTOR);
                }
            }
            lineNumberReader.close();
            JR_pop(&jtry2);
            } else {
            Throwable jcaught2 = jtry2.exception;
            jrethrow2 = jcaught2;
            }
            if (lineNumberReader != null) {
                lineNumberReader.close();
            }
            if (jrethrow2 != null) JR_throw(jrethrow2);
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
      CommonSeps jtemp12;
        StringMaker hardwareBuffer;
        int size;
        hardwareBuffer = (StringMaker { }).jinit_StringMaker_0();
        size = this.componentInterfaceVector.size();
        { int index; for (index = 0; index < size; index++) {
            JObject componentInterface;
            componentInterface = ((JObject)(this.componentInterfaceVector.get_(index)));
            hardwareBuffer.append(JR_lit("Component "));
            hardwareBuffer.appendint(index);
            hardwareBuffer.append(JR_lit(": \n"));
            hardwareBuffer.append(((JString)((void * (*)(void *))JR_method(componentInterface, "toString"))(componentInterface)));
            jtemp12 = CommonSeps_getInstance();
            hardwareBuffer.append(jtemp12.NEW_LINE);
        } }
        return hardwareBuffer.toString();
   }
   virtual bool compareTo(JObject hardwareInterface)
   {
        return true;
   }
   virtual ABHashtable difference(JObject hardwareInterface)
   {
      StdUtil jtemp13;
        jtemp13 = StdUtil_getInstance();
        return jtemp13.NULL_TABLE;
   }
   virtual bool isNextHardware(JString nextLine)
   {
        if (nextLine != null) {
            int index;
            index = nextLine.indexOf_1(JR_lit("Bus"));
            if (index >= 0 && index < 4) {
                return true;
            }
        }
        return false;
   }
};

JString LinuxHardware_PCIFILE;

void LinuxHardware_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   LinuxHardware_PCIFILE = JR_lit("/proc/pci");
}


