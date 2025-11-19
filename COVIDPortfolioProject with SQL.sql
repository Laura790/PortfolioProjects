--SELECT *
--FROM CovidDeaths
--ORDER BY 3,4;


--SELECT * 
--FROM CovidVaccinations
--ORDER BY 3,4;

--Select Data that we are going to be using 
--SELECT Location,date,total_cases,new_cases, total_deaths,population
--FROM CovidDeaths
--ORDER BY 1,2;

----Looking at Total Cases vs Total Deaths 
--Shows the likelihood of dying if you contract covid in your country
--SELECT Location,date,total_cases, total_deaths,(total_deaths/total_cases)*100 as DeathPercentage
--FROM CovidDeaths
--WHERE location like '%States%'
--ORDER BY 1,2;

--Look at Total Cases by Population
--shows what percentage of population got covid
--SELECT Location,date, population,total_cases, (total_cases/population)*100 as PercentagePopulationInfected
--FROM CovidDeaths
----WHERE location like '%states%'
--ORDER BY 1,2;

--Look at countries with highest infection rates compared to population 

--SELECT Location, population, MAX(total_cases) as HighestInfectionCount, Max((total_cases/population))*100 as PercentagePopulationInfected
--FROM CovidDeaths
----WHERE location like '%states%'
--GROUP BY location, population
--ORDER BY PercentagePopulationInfected desc

--show countries with highest death count per population
--SELECT Location, MAX(Cast(total_deaths as int))as TotalDeathCount
--FROM CovidDeaths
----WHERE location like '%states%'
--WHERE continent is not null
--GROUP BY location
--ORDER BY TotalDeathCount desc;

--Let's break things down by continent

--SELECT location, MAX(Cast(total_deaths as int))as TotalDeathCount
--FROM CovidDeaths
----WHERE location like '%states%'
--WHERE continent is  null
--GROUP BY location
--ORDER BY TotalDeathCount desc;

--SELECT continent, MAX(Cast(total_deaths as int))as TotalDeathCount
--FROM CovidDeaths
----WHERE location like '%states%'
--WHERE continent is not null
--GROUP BY continent
--ORDER BY TotalDeathCount desc;


--Global Numbers
--SELECT SUM(new_cases) as total_cases, SUM(cast(new_deaths as int)) as total_deaths , SUM(cast(new_deaths as int))/SUM(new_cases)*100as DeathPercentage
--FROM CovidDeaths 
----WHERE location like '%States%'
--WHERE continent is not null
----GROUP BY date
--ORDER BY 1,2;

--Look at Total Population vs Vaccination

--SELECT dea.continent, dea.location, dea.date,dea.population, vac.new_vaccinations
--,SUM(cast(vac.new_vaccinations as int)) OVER (Partition by dea.location ORDER BY dea.location, dea.Date) as RollingPeopleVaccinated
--,(RollingPeopleVaccinated/population)*100
--FROM CovidDeaths dea
--JOIN CovidVaccinations vac
--	ON dea.location = vac.location
--	and dea.date =vac.date
--WHERE dea.continent is not null
--ORDER BY 1,2,3;


--SELECT dea.continent, dea.location, dea.date,dea.population, vac.new_vaccinations
--,SUM(cast(vac.new_vaccinations as int)) OVER (Partition by dea.location ORDER BY dea.location, dea.Date) as RollingPeopleVaccinated
--,(RollingPeopleVaccinated/population)*100
--FROM CovidDeaths dea
--JOIN CovidVaccinations vac
--	ON dea.location = vac.location
--	and dea.date =vac.date
--WHERE dea.continent is not null
--ORDER BY 1,2,3;

--USE CTE
--with PopvsVac (Continent, Location, date, Population, new_vaccinations, RollingPeopleVaccinated)
--as
--(
--SELECT dea.continent, dea.location, dea.date,dea.population, vac.new_vaccinations
--,SUM(cast(vac.new_vaccinations as int)) OVER (Partition by dea.location ORDER BY dea.location, dea.Date) as RollingPeopleVaccinated
----,(RollingPeopleVaccinated/population)*100
--FROM CovidDeaths dea
--JOIN CovidVaccinations vac
--	ON dea.location = vac.location
--	and dea.date =vac.date
--WHERE dea.continent is not null
----ORDER BY 1,2,3
--)
--SELECT * ,(RollingPeopleVaccinated/Population)*100
--FROM PopvsVac;


--Temp Table
Drop table if exists #PercentPopulationVaccinated
--Create table #PercentPopulationVaccinated
--(
--Continent nvarchar(255),
--Location nvarchar(255),
--Date datetime,
--Population numeric,
--New_Vaccinations numeric,
--RollingPeopleVaccinated numeric,
--)


--Insert into #PercentPopulationVaccinated
--SELECT dea.continent, dea.location, dea.date,dea.population, vac.new_vaccinations
--,SUM(cast(vac.new_vaccinations as int)) OVER (Partition by dea.location ORDER BY dea.location, dea.Date) as RollingPeopleVaccinated
----,(RollingPeopleVaccinated/population)*100
--FROM CovidDeaths dea
--JOIN CovidVaccinations vac
--	ON dea.location = vac.location
--	and dea.date =vac.date
--WHERE dea.continent is not null

--SELECT *,(RollingPeopleVaccinated/Population)*100
--FROM #PercentPopulationVaccinated;


--Create View to store data for later Visualization

Create View PercentPopulationVaccinated as 
SELECT dea.continent, dea.location, dea.date,dea.population, vac.new_vaccinations
,SUM(cast(vac.new_vaccinations as int)) OVER (Partition by dea.location ORDER BY dea.location, dea.Date) as RollingPeopleVaccinated
--,(RollingPeopleVaccinated/population)*100
FROM CovidDeaths dea
JOIN CovidVaccinations vac
	ON dea.location = vac.location
	and dea.date =vac.date
WHERE dea.continent is not null;
--ORDER BY 1,2,3

SELECT * 
FROM PercentPopulationVaccinated