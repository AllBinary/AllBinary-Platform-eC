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
// package org.allbinary.graphics.j2me.workarea.canvas
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "JPanel"
import "MouseListener"
import "MouseMotionListener"
import "KeyListener"
import "MyGraphicItemEventListener"
import "LogUtil"
import "GuiLog"
import "GameInputStrings"
import "GraphicItemInterface"
import "HashMap"
import "IntegerDimension"
import "DefaultMutableTreeNode"
import "CanvasTreeLabel"
import "WorkAreaJTreeJPanel"
import "Color"
import "BasicColorFactory"
import "Grid"
import "LOGGING"
import "Dimension"
import "MutableTreeNode"
import "CanvasDom"
import "StdUtil"
import "PointFactory"
import "MyGraphicItemEventService"
import "GridLayout"
import "GraphicsException"
import "GPoint"
import "BasicArrayListD"
import "BasicArrayList"
import "LinesGraphicItem"
import "GraphicItemFactory"
import "VectorExplosionGenerator"
import "Points"
import "RandomRotationFactory"
import "VectorMirrorGenerator"
import "VectorCenterGenerator"
import "StatusFactory"
import "ToolFactory"
import "Graphics"
import "Node"
import "MouseStrings"
import "MouseEvent"
import "StringMaker"
import "PositionStrings"
import "CommonSeps"
import "CommonStrings"
import "KeyEvent"
import "MyGraphicItemEvent"

public class CanvasJPanel : JPanel
{
public:
   LogUtil logUtil;
   GuiLog guiLog;
   GameInputStrings gameInputStrings;
   JObject selectedTool;
   HashMap graphicItemHashMap;
   IntegerDimension canvasDimension;
   double angle;
   DefaultMutableTreeNode canvasTreeNode;
   CanvasTreeLabel frameLabel;
   WorkAreaJTreeJPanel workAreaJTreeJPanel;
   Grid grid;

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "MouseListener") || !strcmp(jname, "MouseMotionListener") || !strcmp(jname, "KeyListener") || !strcmp(jname, "MyGraphicItemEventListener") || !strcmp(jname, "SWTEventListener") || !strcmp(jname, "EventListener") || JPanel::jimplements(jname);
   }

   void jfields_CanvasJPanel()
   {
    this.logUtil = LogUtil_getInstance();
    this.guiLog = GuiLog_getInstance();
    this.gameInputStrings = GameInputStrings_getInstance();
    this.selectedTool = null;
    this.angle = 0.0;
   }
   CanvasJPanel jinit_CanvasJPanel_4(WorkAreaJTreeJPanel workAreaJTreeJPanel, Dimension dimension, int x, int y)
   {
      jinit_JPanel_0();
      jfields_CanvasJPanel();
      {
        this.grid = (Grid { }).jinit_Grid_0();
        {
            JR_Frame jtry1;
            Throwable jrethrow1 = null;
            JR_push(&jtry1);
            if (setjmp(jtry1.buf) == 0) {
            this.workAreaJTreeJPanel = workAreaJTreeJPanel;
            this.initComponents();
            this.initMyComponents();
            this.setSize(dimension);
            this.setCanvasSize(x, y);
            JR_pop(&jtry1);
            } else {
            Throwable jcaught1 = jtry1.exception;
            if (JR_isA(jcaught1, class(Exception))) {
            Exception e = (Exception)jcaught1;
            if (LOGGING_contains((LOGGING_jclinit(), LOGGING_GRAPHICSCREATION))) {
                this.guiLog.put_4_StringObjectStringException(JR_lit("Constructor Error"), this, JR_lit("contructor"), e);
            }
            }
            else jrethrow1 = jcaught1;
            }
            if (jrethrow1 != null) JR_throw(jrethrow1);
        }
      }
      return this;
   }
   CanvasJPanel jinit_CanvasJPanel_3(WorkAreaJTreeJPanel workAreaJTreeJPanel, Dimension dimension, CanvasDom canvasDom)
   {
      IntegerDimension jtemp3;
      IntegerDimension jtemp4;
      jinit_JPanel_0();
      jfields_CanvasJPanel();
      {
        this.grid = (Grid { }).jinit_Grid_1(canvasDom.getGrid());
        {
            JR_Frame jtry2;
            Throwable jrethrow2 = null;
            JR_push(&jtry2);
            if (setjmp(jtry2.buf) == 0) {
            JObject * graphicItemArray;
            int size;
            this.workAreaJTreeJPanel = workAreaJTreeJPanel;
            this.initComponents();
            this.initMyComponents();
            this.setSize(dimension);
            jtemp3 = canvasDom.getDimension();
            jtemp4 = canvasDom.getDimension();
            this.setCanvasSize(jtemp3.getWidth(), jtemp4.getHeight());
            this.graphicItemHashMap = canvasDom.getGraphicItemHashMap();
            
            graphicItemArray = ((JObject *)((void * (*)(void *))JR_method(this.graphicItemHashMap.keySet(), "toArray"))(this.graphicItemHashMap.keySet()));
            size = JR_len(graphicItemArray);
            { int index; for (index = 0; index < size; index++) {
                MutableTreeNode graphicItemTreeNode;
                graphicItemTreeNode = ((MutableTreeNode)(graphicItemArray[index]));
                this.canvasTreeNode.add(graphicItemTreeNode);
            } }
            this.repaint();
            this.setAngle(canvasDom.getAngle());
            this.workAreaJTreeJPanel.updateTree();
            this.workAreaJTreeJPanel.expand_0();
            this.workAreaJTreeJPanel.repaint();
            JR_pop(&jtry2);
            } else {
            Throwable jcaught2 = jtry2.exception;
            if (JR_isA(jcaught2, class(Exception))) {
            Exception e = (Exception)jcaught2;
            if (LOGGING_contains((LOGGING_jclinit(), LOGGING_GRAPHICSCREATION))) {
                this.guiLog.put_4_StringObjectStringException(JR_lit("Constructor Error"), this, JR_lit("contructor"), e);
            }
            }
            else jrethrow2 = jcaught2;
            }
            if (jrethrow2 != null) JR_throw(jrethrow2);
        }
      }
      return this;
   }
   void initMyComponents()
   {
      Integer jtemp6;
      StdUtil jtemp7;
      PointFactory jtemp8;
        jtemp6 = (Integer { }).jinit_Integer_1(CanvasJPanel_frame);
        this.frameLabel = (CanvasTreeLabel { }).jinit_CanvasTreeLabel_1(JR_concat(JR_ofString(JR_lit("FrameLabel")), JR_ofString(jtemp6.toString())));
        this.canvasTreeNode = (DefaultMutableTreeNode { }).jinit_DefaultMutableTreeNode_1(this.frameLabel);
        CanvasJPanel_frame++;
        this.workAreaJTreeJPanel.add(this.getTreeNode());
        jtemp7 = StdUtil_getInstance();
        this.graphicItemHashMap = jtemp7.createHashMap();
        jtemp8 = PointFactory_getInstance();
        this.grid.grid = jtemp8.createXY(0, 0);
        this.setCanvasDimension((IntegerDimension { }).jinit_IntegerDimension_2(0, 0));
        this.selectedTool = null;
        this.addKeyListener(this);
        this.addMouseListener(this);
        this.addMouseMotionListener(this);
        MyGraphicItemEventService_addListener(this);
   }
   virtual MutableTreeNode getTreeNode()
   {
        return this.canvasTreeNode;
   }
   void initComponents()
   {
        this.setLayout((GridLayout { }).jinit_GridLayout_2(1, 1));
   }
   virtual void setCanvasSize(int x, int y)
   {
        this.grid.isGridPossible = true;
        if (x <= 0) {
            this.grid.isGridPossible = false;
            JR_throw((GraphicsException { }).jinit_GraphicsException_3_StringObjectString(JR_concat(JR_ofString(JR_lit("X Size Error: ")), JR_ofInt(x)), this, JR_lit("setWorkAreaSize")));
        }
        if (y <= 0) {
            this.grid.isGridPossible = false;
            JR_throw((GraphicsException { }).jinit_GraphicsException_3_StringObjectString(JR_concat(JR_ofString(JR_lit("Y Size Error: ")), JR_ofInt(y)), this, JR_lit("setWorkAreaSize")));
        }
        if (x > this.getWidth()) {
            this.grid.isGridPossible = false;
        }
        if (y > this.getHeight()) {
            this.grid.isGridPossible = false;
        }
        this.setCanvasDimension((IntegerDimension { }).jinit_IntegerDimension_2(x, y));
        this.grid.isChanged = true;
   }
   virtual void setGrid_1(GPoint point)
   {
        this.setGrid_2(point.getX(), point.getY());
   }
   virtual void setGrid_2(int xSize, int ySize)
   {
      IntegerDimension jtemp9;
      IntegerDimension jtemp10;
      IntegerDimension jtemp11;
      IntegerDimension jtemp12;
      PointFactory jtemp13;
        {
            JR_Frame jtry3;
            Throwable jrethrow3 = null;
            JR_push(&jtry3);
            if (setjmp(jtry3.buf) == 0) {
            jtemp9 = this.getCanvasDimension();
            if (xSize >= jtemp9.getWidth() / 2 || xSize < 1) {
                jtemp10 = this.getCanvasDimension();
                JR_throw((GraphicsException { }).jinit_GraphicsException_3_StringObjectString(JR_concat(JR_ofString(JR_concat(JR_ofString(JR_concat(JR_ofString(JR_lit("X Size Error: ")), JR_ofInt(xSize))), JR_ofString(JR_lit(" WorkArea X: ")))), JR_ofInt(jtemp10.getWidth())), this, JR_lit("setGrid")));
            }
            jtemp11 = this.getCanvasDimension();
            if (ySize >= jtemp11.getHeight() / 2 || ySize < 1) {
                jtemp12 = this.getCanvasDimension();
                JR_throw((GraphicsException { }).jinit_GraphicsException_3_StringObjectString(JR_concat(JR_ofString(JR_concat(JR_ofString(JR_concat(JR_ofString(JR_lit("Y Size Error")), JR_ofInt(ySize))), JR_ofString(JR_lit(" WorkArea Y: ")))), JR_ofInt(jtemp12.getHeight())), this, JR_lit("setGrid")));
            }
            jtemp13 = PointFactory_getInstance();
            this.grid.grid = jtemp13.createXY(xSize, ySize);
            this.grid.isChanged = true;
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
   virtual void setDefaultGrid()
   {
      IntegerDimension jtemp14;
      IntegerDimension jtemp15;
        int xPixelsPerWorkAreaPixel;
        int yPixelsPerWorkAreaPixel;
        jtemp14 = this.getCanvasDimension();
        xPixelsPerWorkAreaPixel = this.getWidth() / jtemp14.getWidth();
        jtemp15 = this.getCanvasDimension();
        yPixelsPerWorkAreaPixel = this.getHeight() / jtemp15.getHeight();
        this.setGrid_2(1, 1);
        this.grid.isChanged = true;
   }
   virtual double getAngle()
   {
        return this.angle;
   }
   virtual void setAngle(double angle)
   {
        this.angle = angle;
   }
   virtual void addAngle(double angle)
   {
        this.setAngle(this.angle + angle);
   }
   virtual void explodeAll()
   {
      HashMap jtemp17;
      HashMap jtemp18;
      GraphicItemFactory jtemp19;
      GraphicItemFactory jtemp20;
      Points jtemp21;
      HashMap jtemp22;
        BasicArrayList newPoints;
        JObject * graphicItemArray;
        int size;
        int size2;
        newPoints = (BasicArrayListD { }).jinit_BasicArrayListD_0();
        jtemp17 = this.getGraphicItemHashMap();
        
        graphicItemArray = ((JObject *)((void * (*)(void *))JR_method(jtemp17.keySet(), "toArray"))(jtemp17.keySet()));
        size = JR_len(graphicItemArray);
        { int index; for (index = 0; index < size; index++) {
            MutableTreeNode graphicItemNode;
            JObject graphicItem;
            graphicItemNode = ((MutableTreeNode)(graphicItemArray[index]));
            jtemp18 = this.getGraphicItemHashMap();
            graphicItem = ((JObject)(jtemp18.get_(graphicItemNode)));
            if (((JString)((void * (*)(void *))JR_method(graphicItem, "getName"))(graphicItem)) == LinesGraphicItem_getStaticName()) {
                jtemp21 = ((Points)((void * (*)(void *))JR_method(graphicItem, "getPointsInterface"))(graphicItem));
                while (jtemp21.getSize() > 2) {
                    JObject newGraphicItem;
                    GPoint pointOne;
                    GPoint pointTwo;
                    jtemp20 = GraphicItemFactory_getInstance();
                    jtemp19 = jtemp20.getInstance1(((JString)((void * (*)(void *))JR_method(graphicItem, "getName"))(graphicItem)));
                    newGraphicItem = jtemp19.getInstance1(this);
                    pointOne = GPoint_getInstance1(((GPoint)((void * (*)(void *))JR_method(graphicItem, "removePoint"))(graphicItem)));
                    pointTwo = GPoint_getInstance1(((GPoint)((void * (*)(void *))JR_method(graphicItem, "removePoint"))(graphicItem)));
                    if (pointOne != null && pointTwo != null) {
                        ((void (*)(void *, void *))JR_method(newGraphicItem, "addPoint"))(newGraphicItem, pointOne);
                        ((void (*)(void *, void *))JR_method(newGraphicItem, "addPoint"))(newGraphicItem, pointTwo);
                    }
                    newPoints.add(newGraphicItem);
                }
            }
        } }
        size2 = newPoints.size();
        { int index; for (index = 0; index < size2; index++) {
            JObject newGraphicItem;
            newGraphicItem = ((JObject)(newPoints.get_(index)));
            this.canvasTreeNode.add(((MutableTreeNode)((void * (*)(void *))JR_method(newGraphicItem, "getTreeNode"))(newGraphicItem)));
            jtemp22 = this.getGraphicItemHashMap();
            jtemp22.put(((MutableTreeNode)((void * (*)(void *))JR_method(newGraphicItem, "getTreeNode"))(newGraphicItem)), newGraphicItem);
        } }
        this.workAreaJTreeJPanel.updateTree();
        this.workAreaJTreeJPanel.expand_0();
        this.workAreaJTreeJPanel.repaint();
   }
   virtual void explode(int howMuch, int explosionType)
   {
      HashMap jtemp24;
      HashMap jtemp25;
      VectorExplosionGenerator jtemp26;
      Points jtemp27;
      VectorExplosionGenerator jtemp28;
      RandomRotationFactory jtemp29;
        JObject * graphicItemArray;
        int size;
        jtemp24 = this.getGraphicItemHashMap();
        
        graphicItemArray = ((JObject *)((void * (*)(void *))JR_method(jtemp24.keySet(), "toArray"))(jtemp24.keySet()));
        size = JR_len(graphicItemArray);
        { int index; for (index = 0; index < size; index++) {
            JObject item;
            BasicArrayList basicArrayList;
            Points newPoints;
            int angleDelta;
            jtemp25 = this.getGraphicItemHashMap();
            item = ((JObject)(jtemp25.get_(graphicItemArray[index])));
            jtemp27 = ((Points)((void * (*)(void *))JR_method(item, "getPointsInterface"))(item));
            jtemp28 = VectorExplosionGenerator_getInstance();
            jtemp26 = VectorExplosionGenerator_getInstance();
            basicArrayList = jtemp26.createList(jtemp27.getPoints(), howMuch, jtemp28.RANDOM);
            newPoints = (Points { }).jinit_Points_0();
            newPoints.addPoints(basicArrayList);
            ((void (*)(void *, void *))JR_method(item, "setPointsInterface"))(item, newPoints);
            jtemp29 = RandomRotationFactory_getInstance();
            angleDelta = jtemp29.getNextRandomAngle(howMuch);
            ((void (*)(void *, double))JR_method(item, "setAngle"))(item, angleDelta);
        } }
        this.repaint();
   }
   virtual void mirror()
   {
      IntegerDimension jtemp30;
      HashMap jtemp32;
      HashMap jtemp33;
      VectorMirrorGenerator jtemp34;
      Points jtemp35;
        int width;
        JObject * graphicItemArray;
        int size;
        jtemp30 = this.getCanvasDimension();
        width = jtemp30.getWidth();
        jtemp32 = this.getGraphicItemHashMap();
        
        graphicItemArray = ((JObject *)((void * (*)(void *))JR_method(jtemp32.keySet(), "toArray"))(jtemp32.keySet()));
        size = JR_len(graphicItemArray);
        { int index; for (index = 0; index < size; index++) {
            JObject item;
            BasicArrayList basicArrayList;
            Points newPoints;
            jtemp33 = this.getGraphicItemHashMap();
            item = ((JObject)(jtemp33.get_(graphicItemArray[index])));
            jtemp35 = ((Points)((void * (*)(void *))JR_method(item, "getPointsInterface"))(item));
            jtemp34 = VectorMirrorGenerator_getInstance();
            basicArrayList = jtemp34.getInstance2(jtemp35.getPoints(), width);
            newPoints = (Points { }).jinit_Points_0();
            newPoints.addPoints(basicArrayList);
            ((void (*)(void *, void *))JR_method(item, "setPointsInterface"))(item, newPoints);
        } }
        this.repaint();
   }
   virtual void center()
   {
      VectorCenterGenerator jtemp36;
        jtemp36 = (VectorCenterGenerator { }).jinit_VectorCenterGenerator_0();
        jtemp36.transform(this.getGraphicItemHashMap());
        this.repaint();
   }
   virtual void setNewTool()
   {
      StatusFactory jtemp37;
      JObject jtemp38;
      ToolFactory jtemp39;
      HashMap jtemp40;
        {
            JR_Frame jtry4;
            Throwable jrethrow4 = null;
            JR_push(&jtry4);
            if (setjmp(jtry4.buf) == 0) {
            MutableTreeNode newNode;
            jtemp37 = StatusFactory_getInstance();
            jtemp37.setStatus(JR_lit("Tool Selected"));
            jtemp39 = ToolFactory_getInstance();
            jtemp38 = jtemp39.getSelectedToolFactory();
            this.selectedTool = ((JObject)((void * (*)(void *, void *))JR_method(jtemp38, "getInstance1"))(jtemp38, this));
            newNode = ((MutableTreeNode)((void * (*)(void *))JR_method(this.selectedTool, "getTreeNode"))(this.selectedTool));
            jtemp40 = this.getGraphicItemHashMap();
            jtemp40.put(newNode, this.selectedTool);
            this.canvasTreeNode.add(newNode);
            if (this.getSelectedTool() == null) {
                JR_throw((GraphicsException { }).jinit_GraphicsException_3_StringObjectString(JR_lit("No Tool Selected"), this, JR_lit("setSelectedTool")));
            }
            JR_pop(&jtry4);
            } else {
            Throwable jcaught4 = jtry4.exception;
            if (JR_isA(jcaught4, class(Exception))) {
            Exception e = (Exception)jcaught4;
            }
            else jrethrow4 = jcaught4;
            }
            if (jrethrow4 != null) JR_throw(jrethrow4);
        }
   }
   virtual void duplicateGraphicItem(JObject graphicItem)
   {
      HashMap jtemp41;
        JObject graphicItemClone;
        graphicItemClone = ((JObject)((void * (*)(void *))JR_method(graphicItem, "duplicate"))(graphicItem));
        jtemp41 = this.getGraphicItemHashMap();
        jtemp41.put(((MutableTreeNode)((void * (*)(void *))JR_method(graphicItemClone, "getTreeNode"))(graphicItemClone)), graphicItemClone);
        this.canvasTreeNode.add(((MutableTreeNode)((void * (*)(void *))JR_method(graphicItemClone, "getTreeNode"))(graphicItemClone)));
   }
   virtual void duplicateGraphicItemHashMap(HashMap hashMap)
   {
        JObject * mutableTreeNodeArray;
        int size;
        
        mutableTreeNodeArray = ((JObject *)((void * (*)(void *))JR_method(hashMap.keySet(), "toArray"))(hashMap.keySet()));
        size = JR_len(mutableTreeNodeArray);
        { int index; for (index = 0; index < size; index++) {
            MutableTreeNode treeNode;
            JObject graphicItem;
            treeNode = ((MutableTreeNode)(mutableTreeNodeArray[index]));
            graphicItem = ((JObject)(hashMap.get_(treeNode)));
            this.duplicateGraphicItem(graphicItem);
        } }
   }
   virtual HashMap getGraphicItemHashMap()
   {
        return this.graphicItemHashMap;
   }
   virtual int getXPixelsPerWorkAreaPixel()
   {
      Grid jtemp43;
      IntegerDimension jtemp44;
      Grid jtemp45;
        int x;
        jtemp43 = this.getGrid();
        jtemp44 = this.getCanvasDimension();
        x = jtemp43.grid.getX() * (this.getWidth() - 10) / jtemp44.getWidth();
        jtemp45 = this.getGrid();
        if (jtemp45.getZoom() == 1) {
            return 1;
        } else {
            return x;
        }
   }
   virtual int getYPixelsPerWorkAreaPixel()
   {
      Grid jtemp46;
      IntegerDimension jtemp47;
      Grid jtemp48;
        int y;
        jtemp46 = this.getGrid();
        jtemp47 = this.getCanvasDimension();
        y = jtemp46.grid.getY() * (this.getHeight() - 10) / jtemp47.getHeight();
        jtemp48 = this.getGrid();
        if (jtemp48.getZoom() == 1) {
            return 1;
        } else {
            return y;
        }
   }
   virtual JObject getSelectedTool()
   {
        return this.selectedTool;
   }
   virtual void drawItems(Graphics graphics)
   {
      HashMap jtemp50;
      HashMap jtemp51;
        Double angleDouble;
        JObject * graphicItemArray;
        int size;
        angleDouble = (Double { }).jinit_Double_1(this.angle);
        jtemp50 = this.getGraphicItemHashMap();
        
        graphicItemArray = ((JObject *)((void * (*)(void *))JR_method(jtemp50.keySet(), "toArray"))(jtemp50.keySet()));
        size = JR_len(graphicItemArray);
        { int index; for (index = 0; index < size; index++) {
            JObject item;
            jtemp51 = this.getGraphicItemHashMap();
            item = ((JObject)(jtemp51.get_(graphicItemArray[index])));
            ((void (*)(void *, void *, void *, void *, int, int))JR_method(item, "paint"))(item, graphics, angleDouble, this.getCanvasDimension(), this.getXPixelsPerWorkAreaPixel(), this.getYPixelsPerWorkAreaPixel());
        } }
   }
   virtual void drawGrid(Graphics graphics)
   {
        int xAdjust;
        int yAdjust;
        int xLeft;
        int yUpper;
        int xRight;
        int yLower;
        xAdjust = (this.getWidth() % this.getXPixelsPerWorkAreaPixel()) / 2;
        yAdjust = (this.getHeight() % this.getYPixelsPerWorkAreaPixel()) / 2;
        xLeft = xAdjust;
        yUpper = yAdjust;
        xRight = this.getWidth() - xAdjust;
        yLower = this.getHeight() - yAdjust;
        graphics.setColor((CanvasJPanel_jclinit(), CanvasJPanel_gridColor));
        { int value; for (value = yAdjust; value <= this.getHeight() - yAdjust; value += this.getYPixelsPerWorkAreaPixel()) {
            graphics.drawLine(xLeft, value, xRight, value);
        } }
        { int value; for (value = xAdjust; value <= this.getWidth() - xAdjust; value += this.getYPixelsPerWorkAreaPixel()) {
            graphics.drawLine(value, yUpper, value, yLower);
        } }
   }
   virtual void paint(Graphics graphics)
   {
      Grid jtemp52;
      Grid jtemp53;
      Grid jtemp54;
      Grid jtemp55;
      Double jtemp56;
        {
            JR_Frame jtry5;
            Throwable jrethrow5 = null;
            JR_push(&jtry5);
            if (setjmp(jtry5.buf) == 0) {
            jtemp52 = this.getGrid();
            if (jtemp52.isChanged) {
                graphics.setColor((CanvasJPanel_jclinit(), CanvasJPanel_backgroundColor));
                graphics.fillRect(0, 0, this.getWidth(), this.getHeight());
                jtemp53 = this.getGrid();
                jtemp54 = this.getGrid();
                jtemp55 = this.getGrid();
                if (jtemp53.getZoom() > 2 && jtemp54.isGridOn && jtemp55.isGridPossible) {
                    this.setDefaultGrid();
                    this.drawGrid(graphics);
                }
                this.drawItems(graphics);
                jtemp56 = (Double { }).jinit_Double_1(this.getAngle());
                graphics.drawString(jtemp56.toString(), this.getWidth() - 75, this.getHeight() - 15);
                this.grid.isChanged = false;
            }
            JR_pop(&jtry5);
            } else {
            Throwable jcaught5 = jtry5.exception;
            if (JR_isA(jcaught5, class(Exception))) {
            Exception e = (Exception)jcaught5;
            }
            else jrethrow5 = jcaught5;
            }
            if (jrethrow5 != null) JR_throw(jrethrow5);
        }
   }
   virtual void repaint()
   {
        if (this.grid != null) {
            this.grid.isChanged = true;
        }
        JPanel::repaint();
   }
   virtual Node toDom()
   {
      CanvasDom jtemp57;
        jtemp57 = (CanvasDom { }).jinit_CanvasDom_1_CanvasJPanel(this);
        return jtemp57.toDom();
   }
   virtual void changed()
   {
        this.grid.isChanged = true;
   }
   virtual void mouseClicked(MouseEvent mouseEvent)
   {
      StatusFactory jtemp58;
      MouseStrings jtemp59;
      JObject jtemp60;
        jtemp59 = MouseStrings_getInstance();
        jtemp58 = StatusFactory_getInstance();
        jtemp58.setStatusNoLog(JR_concat(JR_ofString(jtemp59.MOUSE_CLICKED_LABEL), JR_ofObject(this.logMouseEvent(mouseEvent))));
        jtemp60 = this.getSelectedTool();
        if (this.getSelectedTool() != null && ((bool (*)(void *))JR_method(jtemp60, "isActive"))(jtemp60)) {
            JObject graphicItem;
            graphicItem = this.getSelectedTool();
            ((void (*)(void *, void *, int, int))JR_method(graphicItem, "mouseClicked"))(graphicItem, mouseEvent, this.getXPixelsPerWorkAreaPixel(), this.getYPixelsPerWorkAreaPixel());
        } else {
            JObject graphicItem;
            this.setNewTool();
            graphicItem = this.getSelectedTool();
            if (graphicItem != null) {
                ((void (*)(void *, void *, int, int))JR_method(graphicItem, "mouseClicked"))(graphicItem, mouseEvent, this.getXPixelsPerWorkAreaPixel(), this.getYPixelsPerWorkAreaPixel());
            }
        }
        this.grid.isChanged = true;
        this.repaint();
        this.workAreaJTreeJPanel.updateTree();
        this.workAreaJTreeJPanel.expand_0();
        this.workAreaJTreeJPanel.repaint();
   }
   virtual void mouseEntered(MouseEvent mouseEvent)
   {
      StatusFactory jtemp61;
        jtemp61 = StatusFactory_getInstance();
        jtemp61.setStatusNoLog(this.logMouseEvent(mouseEvent));
   }
   virtual void mouseExited(MouseEvent mouseEvent)
   {
      StatusFactory jtemp62;
        jtemp62 = StatusFactory_getInstance();
        jtemp62.setStatusNoLog(this.logMouseEvent(mouseEvent));
   }
   virtual void mousePressed(MouseEvent mouseEvent)
   {
      StatusFactory jtemp63;
      MouseStrings jtemp64;
        jtemp64 = MouseStrings_getInstance();
        jtemp63 = StatusFactory_getInstance();
        jtemp63.setStatusNoLog(JR_concat(JR_ofString(jtemp64.MOUSE_PRESSED_LABEL), JR_ofObject(this.logMouseEvent(mouseEvent))));
        if (this.getSelectedTool() != null) {
            JObject graphicItem;
            graphicItem = this.getSelectedTool();
            ((void (*)(void *, void *, int, int))JR_method(graphicItem, "mousePressed"))(graphicItem, mouseEvent, this.getXPixelsPerWorkAreaPixel(), this.getYPixelsPerWorkAreaPixel());
        }
        this.requestFocus();
        this.grid.isChanged = true;
        this.repaint();
   }
   virtual void mouseReleased(MouseEvent mouseEvent)
   {
      StatusFactory jtemp65;
      MouseStrings jtemp66;
        JObject graphicItem;
        jtemp66 = MouseStrings_getInstance();
        jtemp65 = StatusFactory_getInstance();
        jtemp65.setStatusNoLog(JR_concat(JR_ofString(jtemp66.MOUSE_RELEASED_LABEL), JR_ofObject(this.logMouseEvent(mouseEvent))));
        graphicItem = this.getSelectedTool();
        if (graphicItem != null) {
            ((void (*)(void *, void *, int, int))JR_method(graphicItem, "mouseReleased"))(graphicItem, mouseEvent, this.getXPixelsPerWorkAreaPixel(), this.getYPixelsPerWorkAreaPixel());
        }
        this.requestFocus();
        this.grid.isChanged = true;
        this.repaint();
   }
   virtual void mouseDragged(MouseEvent mouseEvent)
   {
      StatusFactory jtemp67;
      MouseStrings jtemp68;
        JObject graphicItem;
        jtemp68 = MouseStrings_getInstance();
        jtemp67 = StatusFactory_getInstance();
        jtemp67.setStatusNoLog(JR_concat(JR_ofString(jtemp68.MOUSE_DRAGGED_LABEL), JR_ofObject(this.logMouseEvent(mouseEvent))));
        graphicItem = this.getSelectedTool();
        if (graphicItem != null) {
            ((void (*)(void *, void *, int, int))JR_method(graphicItem, "mouseDragged"))(graphicItem, mouseEvent, this.getXPixelsPerWorkAreaPixel(), this.getYPixelsPerWorkAreaPixel());
        }
        this.requestFocus();
        this.grid.isChanged = true;
        this.repaint();
   }
   virtual void mouseMoved(MouseEvent mouseEvent)
   {
      StatusFactory jtemp69;
      MouseStrings jtemp70;
      JObject jtemp71;
        jtemp70 = MouseStrings_getInstance();
        jtemp69 = StatusFactory_getInstance();
        jtemp69.setStatusNoLog(JR_concat(JR_ofString(jtemp70.MOUSE_MOVED_LABEL), JR_ofObject(this.logMouseEvent(mouseEvent))));
        jtemp71 = this.getSelectedTool();
        if (this.getSelectedTool() != null && ((bool (*)(void *))JR_method(jtemp71, "isActive"))(jtemp71)) {
            JObject graphicItem;
            graphicItem = this.getSelectedTool();
            ((void (*)(void *, void *, int, int))JR_method(graphicItem, "mouseMoved"))(graphicItem, mouseEvent, this.getXPixelsPerWorkAreaPixel(), this.getYPixelsPerWorkAreaPixel());
        }
        this.requestFocus();
        this.grid.isChanged = true;
        this.repaint();
   }
   JString logMouseEvent(MouseEvent mouseEvent)
   {
      PositionStrings jtemp72;
      CommonSeps jtemp73;
      PositionStrings jtemp74;
        StringMaker stringBuffer;
        stringBuffer = (StringMaker { }).jinit_StringMaker_0();
        jtemp72 = PositionStrings_getInstance();
        stringBuffer.append(jtemp72.X_LABEL);
        stringBuffer.appendint(mouseEvent.getX() / this.getXPixelsPerWorkAreaPixel());
        jtemp73 = CommonSeps_getInstance();
        stringBuffer.append(jtemp73.SPACE);
        jtemp74 = PositionStrings_getInstance();
        stringBuffer.append(jtemp74.Y_LABEL);
        stringBuffer.appendint(mouseEvent.getY() / this.getYPixelsPerWorkAreaPixel());
        return stringBuffer.toString();
   }
   virtual void keyPressed(KeyEvent keyEvent)
   {
      StatusFactory jtemp75;
      JObject jtemp77;
      StatusFactory jtemp78;
        jtemp75 = StatusFactory_getInstance();
        jtemp75.setStatus(JR_lit("Key Pressed"));
        {
            JR_Frame jtry6;
            Throwable jrethrow6 = null;
            JR_push(&jtry6);
            if (setjmp(jtry6.buf) == 0) {
            JObject * graphicItemArray;
            int size;
            
            graphicItemArray = ((JObject *)((void * (*)(void *))JR_method(this.graphicItemHashMap.keySet(), "toArray"))(this.graphicItemHashMap.keySet()));
            size = JR_len(graphicItemArray);
            { int index; for (index = 0; index < size; index++) {
                JObject graphicItemInterface;
                int keyCode;
                graphicItemInterface = ((JObject)(this.graphicItemHashMap.get_(graphicItemArray[index])));
                keyCode = keyEvent.getKeyCode();
                if (((bool (*)(void *))JR_method(graphicItemInterface, "isActive"))(graphicItemInterface)) {
                    if (keyCode == keyEvent.VK_UP) {
                        ((void (*)(void *, int, int))JR_method(graphicItemInterface, "translate"))(graphicItemInterface, 0, -1);
                    } else if (keyCode == keyEvent.VK_DOWN) {
                        ((void (*)(void *, int, int))JR_method(graphicItemInterface, "translate"))(graphicItemInterface, 0, 1);
                    } else if (keyCode == keyEvent.VK_LEFT) {
                        ((void (*)(void *, int, int))JR_method(graphicItemInterface, "translate"))(graphicItemInterface, -1, 0);
                    } else if (keyCode == keyEvent.VK_RIGHT) {
                        ((void (*)(void *, int, int))JR_method(graphicItemInterface, "translate"))(graphicItemInterface, 1, 0);
                    }
                }
            } }
            JR_pop(&jtry6);
            } else {
            Throwable jcaught6 = jtry6.exception;
            if (JR_isA(jcaught6, class(Exception))) {
            Exception e = (Exception)jcaught6;
            CommonStrings commonStrings;
            commonStrings = CommonStrings_getInstance();
            this.logUtil.put(commonStrings.EXCEPTION, this, this.gameInputStrings.KEY_PRESSED, e);
            }
            else jrethrow6 = jcaught6;
            }
            if (jrethrow6 != null) JR_throw(jrethrow6);
        }
        jtemp77 = this.getSelectedTool();
        if (this.getSelectedTool() != null && ((bool (*)(void *))JR_method(jtemp77, "isActive"))(jtemp77)) {
            JObject graphicItem;
            jtemp78 = StatusFactory_getInstance();
            jtemp78.setStatus(JR_lit("Key Pressed for Tool"));
            graphicItem = this.getSelectedTool();
            ((void (*)(void *, void *))JR_method(graphicItem, "keyPressed"))(graphicItem, keyEvent);
        } else {
            this.setNewTool();
        }
        this.grid.isChanged = true;
        this.repaint();
   }
   virtual void keyReleased(KeyEvent keyEvent)
   {
   }
   virtual void keyTyped(KeyEvent keyEvent)
   {
   }
   virtual void delete_(MyGraphicItemEvent evt)
   {
      HashMap jtemp79;
        jtemp79 = this.getGraphicItemHashMap();
        jtemp79.remove(evt.getTreeNode());
        this.workAreaJTreeJPanel.updateTree();
        this.workAreaJTreeJPanel.expand_0();
        this.workAreaJTreeJPanel.repaint();
   }
   virtual void deselect(MyGraphicItemEvent evt)
   {
      HashMap jtemp80;
        JObject graphicItemInterface;
        jtemp80 = this.getGraphicItemHashMap();
        graphicItemInterface = ((JObject)(jtemp80.get_(evt.getTreeNode())));
        if (graphicItemInterface != null) {
            ((void (*)(void *, void *))JR_method(graphicItemInterface, "setColor"))(graphicItemInterface, Color_WHITE);
            ((void (*)(void *))JR_method(graphicItemInterface, "deactivate"))(graphicItemInterface);
            this.workAreaJTreeJPanel.repaint();
        }
   }
   virtual void highlight(MyGraphicItemEvent evt)
   {
      HashMap jtemp81;
        JObject graphicItemInterface;
        jtemp81 = this.getGraphicItemHashMap();
        graphicItemInterface = ((JObject)(jtemp81.get_(evt.getTreeNode())));
        if (graphicItemInterface != null) {
            ((void (*)(void *, void *))JR_method(graphicItemInterface, "setColor"))(graphicItemInterface, Color_YELLOW);
            ((void (*)(void *))JR_method(graphicItemInterface, "activate"))(graphicItemInterface);
            this.workAreaJTreeJPanel.repaint();
        }
   }
   virtual CanvasJPanel duplicate_0()
   {
      IntegerDimension jtemp82;
      IntegerDimension jtemp83;
      Grid jtemp84;
        CanvasJPanel newCanvasJPanel;
        jtemp82 = this.getCanvasDimension();
        jtemp83 = this.getCanvasDimension();
        newCanvasJPanel = (CanvasJPanel { }).jinit_CanvasJPanel_4(this.workAreaJTreeJPanel, this.getSize(), jtemp82.getWidth(), jtemp83.getHeight());
        jtemp84 = this.getGrid();
        newCanvasJPanel.setGrid_1(jtemp84.getGrid());
        newCanvasJPanel.setAngle(this.getAngle());
        newCanvasJPanel.duplicateGraphicItemHashMap(this.getGraphicItemHashMap());
        this.workAreaJTreeJPanel.updateTree();
        this.workAreaJTreeJPanel.expand_0();
        this.workAreaJTreeJPanel.repaint();
        return newCanvasJPanel;
   }
   virtual void duplicate(MyGraphicItemEvent event)
   {
      HashMap jtemp85;
        MutableTreeNode treeNode;
        JObject graphicItem;
        treeNode = event.getTreeNode();
        jtemp85 = this.getGraphicItemHashMap();
        graphicItem = ((JObject)(jtemp85.get_(treeNode)));
        if (graphicItem != null) {
            this.duplicateGraphicItem(graphicItem);
            this.workAreaJTreeJPanel.updateTree();
            this.workAreaJTreeJPanel.expand_0();
            this.workAreaJTreeJPanel.repaint();
        }
   }
   virtual void rotate(MyGraphicItemEvent event)
   {
      HashMap jtemp86;
        MutableTreeNode treeNode;
        JObject graphicItem;
        treeNode = event.getTreeNode();
        jtemp86 = this.getGraphicItemHashMap();
        graphicItem = ((JObject)(jtemp86.get_(treeNode)));
        if (graphicItem != null) {
            ((void (*)(void *, double))JR_method(graphicItem, "addAngle"))(graphicItem, event.getAngle());
        }
   }
   virtual IntegerDimension getCanvasDimension()
   {
        return this.canvasDimension;
   }
   virtual void setCanvasDimension(IntegerDimension canvasDimension)
   {
        this.canvasDimension = canvasDimension;
   }
   virtual Grid getGrid()
   {
        return this.grid;
   }
};

int CanvasJPanel_frame = 0;
Color CanvasJPanel_gridColor;
Color CanvasJPanel_backgroundColor;

void CanvasJPanel_jclinit()
{
   static bool jdone = false;
      BasicColorFactory jtemp1;
      BasicColorFactory jtemp2;
   if (jdone) return;
   jdone = true;
   jtemp1 = BasicColorFactory_getInstance();
    
   CanvasJPanel_gridColor = (Color { }).jinit_Color_1_int(jtemp1.WHITE.intValue());
   jtemp2 = BasicColorFactory_getInstance();
    
   CanvasJPanel_backgroundColor = (Color { }).jinit_Color_1_int(jtemp2.CLEAR_COLOR.intValue());
}


