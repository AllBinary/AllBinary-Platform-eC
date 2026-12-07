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
import "JPanel"
import "WorkAreaJPanelInterface"
import "MyCanvasEventListener"
import "EventListener"
import "LogUtil"
import "LinkedList"
import "Document"
import "PropertiesJPanel"
import "WorkAreaJTreeJPanel"
import "CanvasJPanel"
import "Component"
import "Dimension"
import "BasicArrayList"
import "Node"
import "CanvasDom"
import "LOGGING"
import "WorkAreaDom"
import "GridLayout"
import "GridBagLayout"
import "GridBagConstraints"
import "ToolJPanel"
import "MyCanvasEventService"
import "StdUtil"
import "HashMap"
import "MutableTreeNode"
import "DomHelper"
import "KeyAdapter"
import "KeyEvent"
import "StatusFactory"
import "MyCanvasEvent"

public class WorkAreaJPanel : JPanel
{
public:
   LogUtil logUtil;
   LinkedList canvasJPanelList;
   JPanel canvasHolderJPanel;
   JString name;
   int selectedFrame;
   PropertiesJPanel propertiesJPanel;
   WorkAreaJTreeJPanel workAreaJTreeJPanel;
   bool isPlaying;
   JPanel innerJPanel;

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "WorkAreaJPanelInterface") || !strcmp(jname, "MyCanvasEventListener") || !strcmp(jname, "EventListener") || !strcmp(jname, "Runnable") || !strcmp(jname, "KeyListener") || !strcmp(jname, "SWTEventListener") || JPanel::jimplements(jname);
   }

   void jfields_WorkAreaJPanel()
   {
    this.logUtil = LogUtil_getInstance();
    this.isPlaying = false;
   }
   WorkAreaJPanel jinit_WorkAreaJPanel_4(JString name, Dimension dimension, int x, int y)
   {
      jinit_JPanel_0();
      jfields_WorkAreaJPanel();
      {
        {
            JR_Frame jtry1;
            Throwable jrethrow1 = null;
            JR_push(&jtry1);
            if (setjmp(jtry1.buf) == 0) {
            CanvasJPanel canvasJPanel;
            this.initComponents();
            this.name = name;
            this.initMyComponents(dimension);
            this.workAreaJTreeJPanel = (WorkAreaJTreeJPanel { }).jinit_WorkAreaJTreeJPanel_1(this.name);
            canvasJPanel = (CanvasJPanel { }).jinit_CanvasJPanel_4(this.workAreaJTreeJPanel, this.getSize(), x, y);
            this.canvasJPanelList.add(canvasJPanel);
            this.selectedFrame = 0;
            this.propertiesJPanel.set_(this.workAreaJTreeJPanel);
            this.canvasHolderJPanel.add(((Component)(canvasJPanel)));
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
   WorkAreaJPanel jinit_WorkAreaJPanel_2(WorkAreaDom workAreaDom, Dimension dimension)
   {
      jinit_JPanel_0();
      jfields_WorkAreaJPanel();
      {
        {
            JR_Frame jtry2;
            Throwable jrethrow2 = null;
            JR_push(&jtry2);
            if (setjmp(jtry2.buf) == 0) {
            BasicArrayList canvasNodeList;
            int numberOfFrames;
            this.initComponents();
            this.name = workAreaDom.getName();
            this.initMyComponents(dimension);
            canvasNodeList = workAreaDom.getCanvasNodes();
            numberOfFrames = canvasNodeList.size();
            { int index; for (index = 0; index < numberOfFrames; index++) {
                Node node;
                CanvasJPanel canvasJPanel;
                node = ((Node)(canvasNodeList.get_(index)));
                canvasJPanel = (CanvasJPanel { }).jinit_CanvasJPanel_3(this.workAreaJTreeJPanel, this.getSize(), (CanvasDom { }).jinit_CanvasDom_1_Node(node));
                this.canvasJPanelList.add(canvasJPanel);
            } }
            this.selectedFrame = 0;
            this.canvasHolderJPanel.add(((Component)(this.getCurrentFrame())));
            this.propertiesJPanel.set_(this.workAreaJTreeJPanel);
            JR_pop(&jtry2);
            } else {
            Throwable jcaught2 = jtry2.exception;
            if (JR_isA(jcaught2, class(Exception))) {
            Exception e = (Exception)jcaught2;
            if (LOGGING_contains((LOGGING_jclinit(), LOGGING_LOADINGERROR))) {
                this.logUtil.put(JR_lit("Constructor Error"), this, JR_lit("WorkAreaJPanel"), e);
            }
            JR_throw(e);
            }
            else jrethrow2 = jcaught2;
            }
            if (jrethrow2 != null) JR_throw(jrethrow2);
        }
      }
      return this;
   }
   void initMyComponents(Dimension dimension)
   {
        GridBagLayout gridBagLayout;
        GridBagConstraints gridBagConstraints;
        ToolJPanel toolJPanel;
        this.workAreaJTreeJPanel = (WorkAreaJTreeJPanel { }).jinit_WorkAreaJTreeJPanel_1(this.name);
        this.canvasHolderJPanel = (JPanel { }).jinit_JPanel_0();
        this.canvasHolderJPanel.setSize(dimension);
        this.canvasHolderJPanel.setLayout((GridLayout { }).jinit_GridLayout_2(1, 1));
        this.setSize(dimension);
        this.canvasJPanelList = (LinkedList { }).jinit_LinkedList_0();
        gridBagLayout = (GridBagLayout { }).jinit_GridBagLayout_0();
        gridBagConstraints = (GridBagConstraints { }).jinit_GridBagConstraints_0();
        this.innerJPanel.setLayout(gridBagLayout);
        gridBagConstraints.gridx = 0;
        gridBagConstraints.gridy = 0;
        gridBagConstraints.gridwidth = 1;
        gridBagConstraints.fill = GridBagConstraints_BOTH;
        gridBagConstraints.weightx = .05;
        gridBagConstraints.weighty = .05;
        toolJPanel = (ToolJPanel { }).jinit_ToolJPanel_0();
        gridBagLayout.setConstraints(toolJPanel, gridBagConstraints);
        this.innerJPanel.add(toolJPanel);
        gridBagConstraints = (GridBagConstraints { }).jinit_GridBagConstraints_0();
        gridBagConstraints.gridx = 1;
        gridBagConstraints.gridy = 0;
        gridBagConstraints.gridwidth = 6;
        gridBagConstraints.fill = GridBagConstraints_BOTH;
        gridBagConstraints.weightx = 1;
        gridBagConstraints.weighty = 1;
        gridBagLayout.setConstraints(this.canvasHolderJPanel, gridBagConstraints);
        this.innerJPanel.add(this.canvasHolderJPanel);
        gridBagConstraints = (GridBagConstraints { }).jinit_GridBagConstraints_0();
        gridBagConstraints.gridx = 8;
        gridBagConstraints.gridy = 0;
        gridBagConstraints.gridwidth = GridBagConstraints_REMAINDER;
        gridBagConstraints.fill = GridBagConstraints_BOTH;
        gridBagConstraints.weightx = .1;
        gridBagConstraints.weighty = .1;
        this.propertiesJPanel = (PropertiesJPanel { }).jinit_PropertiesJPanel_0();
        gridBagLayout.setConstraints(this.propertiesJPanel, gridBagConstraints);
        this.innerJPanel.add(this.propertiesJPanel);
        MyCanvasEventService_addListener(((JObject)(this)));
   }
   HashMap getCanvasHashMap()
   {
      StdUtil jtemp1;
        HashMap canvasJPanelHashMap;
        int size;
        jtemp1 = StdUtil_getInstance();
        canvasJPanelHashMap = jtemp1.createHashMap();
        size = this.canvasJPanelList.size();
        { int index; for (index = 0; index < size; index++) {
            CanvasJPanel canvasJPanel;
            canvasJPanel = ((CanvasJPanel)(this.canvasJPanelList.get_(index)));
            canvasJPanelHashMap.put(canvasJPanel.getTreeNode(), (Integer { }).jinit_Integer_1(index));
        } }
        return canvasJPanelHashMap;
   }
   virtual void play()
   {
        this.isPlaying = true;
   }
   virtual void stop()
   {
        this.isPlaying = false;
   }
   virtual bool isPlaying()
   {
        return this.isPlaying;
   }
   virtual JString getName()
   {
        return this.name;
   }
   virtual void setName(JString value)
   {
        this.name = value;
   }
   virtual void disableCanvas()
   {
        this.canvasHolderJPanel.removeAll();
   }
   virtual void enableCanvas()
   {
        this.canvasHolderJPanel.add(((Component)(this.getCurrentFrame())));
   }
   virtual void deselect()
   {
        JPanel::setVisible(false);
   }
   virtual void select()
   {
        JPanel::setVisible(true);
        if (this.canvasHolderJPanel.getComponentCount() == 1) {
            Component component;
            component = this.canvasHolderJPanel.getComponent(0);
            if (component != null) {
                component.repaint();
            }
        }
   }
   virtual void changeZoom(int factor)
   {
      Grid jtemp2;
      Grid jtemp3;
        int size;
        size = this.canvasJPanelList.size();
        { int index; for (index = 0; index < size; index++) {
            CanvasJPanel canvasJPanel;
            canvasJPanel = ((CanvasJPanel)(this.canvasJPanelList.get_(index)));
            jtemp3 = canvasJPanel.getGrid();
            jtemp2 = canvasJPanel.getGrid();
            jtemp2.setZoom(jtemp3.getZoom() + factor);
        } }
   }
   virtual CanvasJPanel getCurrentFrame()
   {
        return ((CanvasJPanel)(this.canvasJPanelList.get_(this.selectedFrame)));
   }
   void initDuplicate(CanvasJPanel newCanvasJPanel)
   {
        if (newCanvasJPanel != null) {
            this.canvasJPanelList.add(newCanvasJPanel);
            this.select_1_int(this.canvasJPanelList.size() - 1);
        }
   }
   void duplicate_1_MutableTreeNode(MutableTreeNode treeNode)
   {
        HashMap canvasJPanelHashMap;
        canvasJPanelHashMap = this.getCanvasHashMap();
        if (canvasJPanelHashMap.containsKey(treeNode)) {
            Integer frameInteger;
            CanvasJPanel canvasJPanel;
            frameInteger = ((Integer)(canvasJPanelHashMap.get_(treeNode)));
            canvasJPanel = ((CanvasJPanel)(this.canvasJPanelList.get_(frameInteger.intValue())));
            this.initDuplicate(canvasJPanel.duplicate_0());
        }
   }
   virtual void autoRotate(int increments, int totalAngle)
   {
        int incrementAngle;
        incrementAngle = (totalAngle / increments);
        { int index; for (index = 1; index < increments; index++) {
            CanvasJPanel canvasJPanel;
            CanvasJPanel newCanvasJPanel;
            canvasJPanel = ((CanvasJPanel)(this.getCurrentFrame()));
            newCanvasJPanel = canvasJPanel.duplicate_0();
            newCanvasJPanel.setAngle(incrementAngle * index);
            this.initDuplicate(newCanvasJPanel);
        } }
   }
   virtual void explodeAll()
   {
        CanvasJPanel canvasJPanel;
        canvasJPanel = ((CanvasJPanel)(this.getCurrentFrame()));
        canvasJPanel.explodeAll();
   }
   virtual void autoExplode(int numberOfFrames, int explodeType)
   {
        { int index; for (index = 1; index < numberOfFrames; index++) {
            CanvasJPanel canvasJPanel;
            CanvasJPanel newCanvasJPanel;
            canvasJPanel = ((CanvasJPanel)(this.getCurrentFrame()));
            newCanvasJPanel = canvasJPanel.duplicate_0();
            newCanvasJPanel.explode(index + 1, explodeType);
            this.initDuplicate(newCanvasJPanel);
        } }
   }
   virtual void autoMirror()
   {
        CanvasJPanel canvasJPanel;
        CanvasJPanel newCanvasJPanel;
        canvasJPanel = ((CanvasJPanel)(this.getCurrentFrame()));
        newCanvasJPanel = canvasJPanel.duplicate_0();
        newCanvasJPanel.mirror();
        this.initDuplicate(newCanvasJPanel);
   }
   void select_1_int(int index)
   {
        if (index < this.canvasJPanelList.size()) {
            CanvasJPanel canvasJPanel;
            canvasJPanel = ((CanvasJPanel)(this.canvasJPanelList.get_(index)));
            if (canvasJPanel != null) {
                this.canvasHolderJPanel.removeAll();
                this.canvasHolderJPanel.add(canvasJPanel);
                this.selectedFrame = index;
                canvasJPanel.changed();
                this.canvasHolderJPanel.repaint();
                canvasJPanel.repaint();
            }
        }
   }
   void select_1_MutableTreeNode(MutableTreeNode treeNode)
   {
        HashMap canvasJPanelHashMap;
        Integer frameInteger;
        canvasJPanelHashMap = this.getCanvasHashMap();
        frameInteger = ((Integer)(canvasJPanelHashMap.get_(treeNode)));
        if (frameInteger != null) {
            this.select_1_int(frameInteger.intValue());
        }
   }
   virtual Document toDocument()
   {
      DomHelper jtemp4;
        Node workAreaNode;
        Node nameNode;
        Node nameTextNode;
        Node framesNode;
        int size;
        jtemp4 = DomHelper_getInstance();
        WorkAreaJPanel_document = jtemp4.createDocument_0();
        workAreaNode = WorkAreaJPanel_document.createElement((WorkAreaDom_jclinit(), WorkAreaDom_WORKAREA));
        nameNode = WorkAreaJPanel_document.createElement((WorkAreaDom_jclinit(), WorkAreaDom_NAME));
        nameTextNode = WorkAreaJPanel_document.createTextNode(this.name);
        nameNode.appendChild(nameTextNode);
        framesNode = WorkAreaJPanel_document.createElement((WorkAreaDom_jclinit(), WorkAreaDom_FRAMES));
        size = this.canvasJPanelList.size();
        { int index; for (index = 0; index < size; index++) {
            CanvasJPanel canvasJPanel;
            canvasJPanel = ((CanvasJPanel)(this.canvasJPanelList.get_(index)));
            framesNode.appendChild(canvasJPanel.toDom());
        } }
        workAreaNode.appendChild(nameNode);
        workAreaNode.appendChild(framesNode);
        WorkAreaJPanel_document.appendChild(workAreaNode);
        return WorkAreaJPanel_document;
   }
   void initComponents()
   {
        this.innerJPanel = (JPanel { }).jinit_JPanel_0();
        this.setLayout((GridLayout { }).jinit_GridLayout_2(1, 1));
        this.innerJPanel.addKeyListener(null /* Java anonymous class of KeyAdapter: not converted */);
        this.add(this.innerJPanel);
   }
   void innerJPanelKeyReleased(KeyEvent evt)
   {
      StatusFactory jtemp5;
        jtemp5 = StatusFactory_getInstance();
        jtemp5.setStatus(JR_lit("Key Pressed1"));
   }
   void innerJPanelKeyPressed(KeyEvent evt)
   {
      StatusFactory jtemp6;
        jtemp6 = StatusFactory_getInstance();
        jtemp6.setStatus(JR_lit("Key Pressed2"));
   }
   void innerJPanelKeyTyped(KeyEvent evt)
   {
      StatusFactory jtemp7;
        jtemp7 = StatusFactory_getInstance();
        jtemp7.setStatus(JR_lit("Key Pressed3"));
   }
   virtual void keyPressed(KeyEvent keyEvent)
   {
      CanvasJPanel jtemp8;
        jtemp8 = this.getCurrentFrame();
        jtemp8.keyPressed(keyEvent);
   }
   virtual void keyReleased(KeyEvent keyEvent)
   {
   }
   virtual void keyTyped(KeyEvent keyEvent)
   {
   }
   virtual void delete_(MyCanvasEvent evt)
   {
        HashMap canvasJPanelHashMap;
        canvasJPanelHashMap = this.getCanvasHashMap();
        if (canvasJPanelHashMap.containsKey(evt.getTreeNode())) {
            Integer frameInt;
            this.canvasHolderJPanel.removeAll();
            frameInt = ((Integer)(canvasJPanelHashMap.get_(evt.getTreeNode())));
            this.canvasJPanelList.remove(frameInt.intValue());
            this.select_1_int(frameInt.intValue());
        }
   }
   virtual void duplicate(MyCanvasEvent evt)
   {
        this.duplicate_1_MutableTreeNode(evt.getTreeNode());
   }
   virtual void select(MyCanvasEvent evt)
   {
      StatusFactory jtemp9;
        this.select_1_MutableTreeNode(evt.getTreeNode());
        jtemp9 = StatusFactory_getInstance();
        jtemp9.setStatus(JR_lit("Frame Selected"));
   }
   virtual void rotate(MyCanvasEvent evt)
   {
      StatusFactory jtemp10;
        HashMap canvasJPanelHashMap;
        MutableTreeNode treeNode;
        Integer frameInt;
        CanvasJPanel canvasJPanel;
        canvasJPanelHashMap = this.getCanvasHashMap();
        treeNode = evt.getTreeNode();
        frameInt = ((Integer)(canvasJPanelHashMap.get_(evt.getTreeNode())));
        canvasJPanel = ((CanvasJPanel)(this.canvasJPanelList.get_(frameInt.intValue())));
        if (canvasJPanel != null) {
            canvasJPanel.addAngle(evt.getAngle());
            this.select_1_int(frameInt.intValue());
        }
        jtemp10 = StatusFactory_getInstance();
        jtemp10.setStatus(JR_lit("Canvas Rotated"));
   }
   virtual void explode(MyCanvasEvent evt)
   {
        this.explodeAll();
   }
   virtual void autoExplode(MyCanvasEvent evt)
   {
        this.autoExplode(10, 0);
   }
   virtual void center_0()
   {
        CanvasJPanel canvasJPanel;
        canvasJPanel = ((CanvasJPanel)(this.getCurrentFrame()));
        canvasJPanel.center();
   }
   virtual void center(MyCanvasEvent evt)
   {
        this.center_0();
   }
   virtual void run()
   {
        {
            JR_Frame jtry3;
            Throwable jrethrow3 = null;
            JR_push(&jtry3);
            if (setjmp(jtry3.buf) == 0) {
            while (true) {
                if (this.isPlaying()) {
                    int size;
                    size = this.canvasJPanelList.size();
                    { int index; for (index = 0; index < size; index++) {
                        if (!this.isPlaying()) {
                            break;
                        }
                        this.select_1_int(index);
                        Thread_sleep(100);
                    } }
                } else {
                    Thread_sleep(500);
                }
                Thread_sleep(250);
            }
            JR_pop(&jtry3);
            } else {
            Throwable jcaught3 = jtry3.exception;
            if (JR_isA(jcaught3, class(Exception))) {
            Exception e = (Exception)jcaught3;
            }
            else jrethrow3 = jcaught3;
            }
            if (jrethrow3 != null) JR_throw(jrethrow3);
        }
   }
};

Document WorkAreaJPanel_document = null;

void WorkAreaJPanel_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}

Document WorkAreaJPanel_getDocument()
{
        return WorkAreaJPanel_document;
}


