package com.portfolio.RegisterDao;

import com.portfolio.RegisterBo.ProjectBo;

import java.io.InputStream;

public interface ProjectDao {
    boolean saveProjectWithImage(ProjectBo project, InputStream imageStream);
}
